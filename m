From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.qtmultimedia: patch for pipewire and other
Date: Sat, 14 Feb 2026 08:59:55 +0000
Message-ID: <490318.rc2807255711@nixpkgs.nixlore.dev>
In-Reply-To: <490318.rc2807137442@nixpkgs.nixlore.dev>
References: <490318@nixpkgs.nixlore.dev> <490318.rc2807137442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490318#discussion_r2807255711
X-GitHub-Login: Bot-wxt1221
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

Well I just want to resolve the cmake warning and it did work.
