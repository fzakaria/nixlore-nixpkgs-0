From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: use installFonts hook
Date: Mon, 30 Mar 2026 11:36:32 +0000
Message-ID: <500040.rc3009233881@nixpkgs.nixlore.dev>
In-Reply-To: <500040.patch.2df35b4f698c@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev> <500040.patch.2df35b4f698c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040#discussion_r3009233881
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/dejavu-fonts/default.nix b/pkgs/data/fonts/dejavu-fonts/default.nix

Could not build the package:

```
this derivation will be built:
  /nix/store/qfiij94dqh07yp40gw6d43cfyy6h0f9c-dejavu-fonts-2.37.drv
building '/nix/store/qfiij94dqh07yp40gw6d43cfyy6h0f9c-dejavu-fonts-2.37.drv'...
Running phase: unpackPhase
variable $src or $srcs should point to the source
note: keeping build directory '/nix/var/nix/builds/nix-3373989-2945281476/build'
error: Cannot build '/nix/store/qfiij94dqh07yp40gw6d43cfyy6h0f9c-dejavu-fonts-2.37.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/fa4vjd3lmm8lm1ll6i3crfw8sz1b8nlz-dejavu-fonts-2.37
       Last 2 log lines:
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run:
         nix-store -l /nix/store/qfiij94dqh07yp40gw6d43cfyy6h0f9c-dejavu-fonts-2.37.drv
```

`minimal` and the main package don't define their own `src`s. Those packages copy some files from `full-ttf`.

I suggest to keep `buildCommand` of `minimal` and the main package as is (we may need to change path components) and change only `full-ttf` to use `installFonts`.
