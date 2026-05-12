From: "xilec" <xilec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Tue, 12 May 2026 04:59:37 +0000
Message-ID: <507754.c4427471315@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4427471315
X-GitHub-Login: xilec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing — likely a latent runtime bug (not caught by CI) in the current squash:

```nix
--set ALSA_PLUGIN_DIR "${
  lib.makeSearchPathOutput "lib" "lib/alsa-lib" [
    pipewire
    alsa-plugins
  ]
}"
```

`lib.makeSearchPathOutput` produces a `:`-joined string (`/…/pipewire/lib/alsa-lib:/…/alsa-plugins/lib/alsa-lib`). That works for `PATH`-style env vars, but **`ALSA_PLUGIN_DIR` is a single directory** — `alsa-lib` reads it via plain `getenv` and treats the whole string as one path, so neither plugin tree is found at runtime. Symptom on PipeWire systems: CPAL opens the ALSA `"default"` device but receives zero samples, because `libasound_module_pcm_pulse.so` is not on a path ALSA can resolve.

The build is green because plugin loading is `dlopen` at runtime — link-time checks don't see it.

Upstream Handy hit the exact same issue and fixed it via `symlinkJoin`: cjpais/Handy#1226 ("nix: set `ALSA_PLUGIN_DIR` via `symlinkJoin`", merged 2026-04-05). PR body:
> ALSA treats the combined string as a single path and fails. Use a `symlinkJoin` to present a single directory that contains both plugin trees.

Equivalent fix here:

```nix
let
  combinedAlsaPlugins = symlinkJoin {
    name = "combined-alsa-plugins";
    paths = [
      "${pipewire}/lib/alsa-lib"
      "${alsa-plugins}/lib/alsa-lib"
    ];
  };
in
…
gappsWrapperArgs+=(
  --set WEBKIT_DISABLE_DMABUF_RENDERER 1
  --set ALSA_PLUGIN_DIR "${combinedAlsaPlugins}"
)
```
