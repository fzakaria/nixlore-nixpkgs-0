From: "Daniil-Makarov" <Daniil-Makarov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regreet: static background images still go through GStreamer video decoding (glycin loaders missing from the wrapper)
Date: Thu, 27 Aug 2026 11:47:03 +0000
Message-ID: <557002.c5438509897@nixpkgs.nixlore.dev>
In-Reply-To: <557002@nixpkgs.nixlore.dev>
References: <557002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557002#issuecomment-5438509897
X-GitHub-Login: Daniil-Makarov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction to my report above — the diagnosis holds, but **the fix I proposed is incomplete and the CPU numbers I quoted are unreliable**. Please don't act on them; here is the corrected analysis.

**What was wrong with my numbers.** I measured idle CPU of the greeter process, but the GStreamer spin does not always materialise inside a short measurement window, and in some runs my process selection picked the wrong PID. Re-running the same configurations gave both 27 s and 0.0 s per 20 s of idle for the *same* build, so those figures do not discriminate anything. Sorry for the noise.

**Reliable indicators** I switched to, both binary and reproducible:

* `grep -c libgst /proc/$PID/maps` — 105 mappings when `gtk::MediaFile` is constructed (the GStreamer fallback), 45 when it is not;
* presence of `glycin-*` loader processes — non-zero only when glycin actually got to spawn a loader.

**Corrected result.** glycin needs three things, and the wrapper provides none of them; missing *any one* of them puts ReGreet back on the GStreamer fallback:

| XDG_DATA_DIRS: `glycin-loaders` | XDG_DATA_DIRS: `shared-mime-info` | PATH: `bubblewrap` | libgst mappings | glycin loader processes |
| --- | --- | --- | --- | --- |
| — | — | — | 105 | 0 |
| ✓ | — | ✓ | 105 | 0 |
| — | ✓ | ✓ | 105 | 0 |
| ✓ | ✓ | — | 105 | 0 |
| ✓ | ✓ | ✓ | **45** | **3** |

The missing piece I had overlooked is **`shared-mime-info`**. Without the MIME database, the file's content type cannot be determined, so glycin never even reaches the point of spawning a loader — which is also why the loader's own stderr showed nothing. And it explains why this is invisible when ReGreet is started from a normal desktop session: `XDG_DATA_DIRS` there already carries both the MIME database and the loaders, while a greeter session has neither.

For the record, with all three present the background image is decoded by glycin, `gtk::MediaFile` is never constructed, and the greeter no longer dies. Config used: `services.displayManager.regreet.settings.background = { path = …jpg; fit = "Cover"; }`.

**So the fix is:**

```nix
  preFixup = ''
    gappsWrapperArgs+=(
      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
      --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
      --prefix PATH : "${lib.makeBinPath [ bubblewrap ]}"
    )
  '';
```

(or the first line via `libglycin.setupHook` + `glycin-loaders` in `buildInputs`, which produces the same `XDG_DATA_DIRS` prefix.)

This also sharpens the question from my report: since `bwrap` is not in `PATH` on a stock NixOS system and the MIME database is not guaranteed either, maybe `libglycin`'s `path-hook.sh` is the right place for both, so that every glycin consumer gets a working setup rather than each package rediscovering this. I am still happy to open the PR — for regreet only, or in the hook, whichever you prefer.
