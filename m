From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 148.0.7778.215 -> 149.0.7827.53
Date: Wed, 03 Jun 2026 12:05:14 +0000
Message-ID: <527283.rc3348282281@nixpkgs.nixlore.dev>
In-Reply-To: <527283.rc3347661849@nixpkgs.nixlore.dev>
References: <527283@nixpkgs.nixlore.dev> <527283.rc3347661849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527283#discussion_r3348282281
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -973,7 +994,11 @@ let
> [...]
>      # our Clang is always older than Chromium's and the build logs have a size
>      # of approx. 25 MB without this option (and this saves e.g. 66 %).
> -    env.NIX_CFLAGS_COMPILE = "-Wno-unknown-warning-option -Wno-unused-command-line-argument -Wno-shadow";
> +    env.NIX_CFLAGS_COMPILE =
> +      "-Wno-unknown-warning-option -Wno-unused-command-line-argument -Wno-shadow"
> +      # warning: '_LIBCPP_HARDENING_MODE' macro redefined [-Wmacro-redefined]
> +      # because of hardeningDisable = [ "strictflexarrays1" ];
> +      + lib.optionalString (chromiumVersionAtLeast "149") " -Wno-macro-redefined";

I am aware and have been for a while. I decided against muting this warning until now to remind of a thing I should approach upstream for.

And I gated it behind M149 not because versions prior to M149 don't need it too, but because I did not want to trigger rebuilds for all of electron-source as part of a major version bump. I have a few other changes planned that will also trigger rebuilds and I intend to group larger rebuilds into a single PR.
