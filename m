From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 148.0.7778.215 -> 149.0.7827.53
Date: Wed, 03 Jun 2026 10:20:07 +0000
Message-ID: <527283.rc3347661849@nixpkgs.nixlore.dev>
In-Reply-To: <527283.patch.abfe209eeca4@nixpkgs.nixlore.dev>
References: <527283@nixpkgs.nixlore.dev> <527283.patch.abfe209eeca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527283#discussion_r3347661849
X-GitHub-Login: TomaSajt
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

Seems like every current source build of electron is also spamming this warning. Probably shouldn't be conditional on version. (I checked the normal chromium 148 build as well, it's also spamming it)
