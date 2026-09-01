From: "FrameAutomata" <FrameAutomata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Tue, 01 Sep 2026 21:32:25 +0000
Message-ID: <552984.c5500721604@nixpkgs.nixlore.dev>
In-Reply-To: <552984@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#issuecomment-5500721604
X-GitHub-Login: FrameAutomata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux (NixOS). Built from this PR's head with `nix build 'github:NixOS/nixpkgs?ref=refs/pull/552984/head#aurral'` — builds clean.

I specifically checked sharp at runtime, since a green `nixpkgs-review` proves the derivation builds but not that the native bindings load. aurral 2.8.0 still depends on `sharp ^0.35.3`, and this derivation ships npm's prebuilt `@img/sharp-linux-x64` plus its bundled `libvips-cpp.so.8.18.3` rather than building against nixpkgs' vips — a combination that can fail at `dlopen` time on NixOS, so it seemed worth confirming rather than assuming.

It works:

```
SHARP OK — resized to 270 byte jpeg; libvips 8.18.3
```

Verified both with a bare `node` and under the wrapper's environment (`LD_PRELOAD` jemalloc + `LD_LIBRARY_PATH` sqlite). No patchelf needed.

Worth recording because the opposite is easy to conclude. I maintain an out-of-tree aurral derivation that runs `autoPatchelfHook` across `node_modules`, hit segfaults from the sharp prebuilt, and worked around them with `SHARP_FORCE_GLOBAL_LIBVIPS` and a source build against nixpkgs vips. Leaving the prebuilt unpatched, as you do, is simpler and works — I'd been blaming the prebuilt when the patching was the likely cause.

Nothing blocking from me; just an independent runtime confirmation on hardware that isn't the author's.


---

*Disclosure per the Nixpkgs automation/AI policy: this comment was drafted with Claude Code (Claude Opus 5). The build and the runtime sharp test were executed and reviewed by me before posting. Apologies for the omission on the original post — added retroactively.*
