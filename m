From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.qtmultimedia: patch for pipewire and other
Date: Sat, 14 Feb 2026 07:55:23 +0000
Message-ID: <490318.rc2807173990@nixpkgs.nixlore.dev>
In-Reply-To: <490318.rc2807137442@nixpkgs.nixlore.dev>
References: <490318@nixpkgs.nixlore.dev> <490318.rc2807137442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490318#discussion_r2807173990
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
> @@ -62,10 +68,21 @@ qtModule {
> [...]
> +  patches =
> +    lib.optionals stdenv.hostPlatform.isMinGW [
> +      ./windows-no-uppercase-libs.patch
> +      ./windows-resolve-function-name.patch
> +    ]
> +    ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [
> +      (replaceVars ./non-windows-patch-ffmpeg.patch {
> +        ffmpeg-lib = ffmpeg.dev;

Actually looking at this more, it's just using pkg-config and it's being weird about static deps and it shouldn't matter anyway because we build the gstreamer backend, which is what is preferred by upstream.
