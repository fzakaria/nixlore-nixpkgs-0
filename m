From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skia: 144-unstable-2025-12-02 -> 148-unstable-2026-06-23, ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-07-06
Date: Fri, 17 Jul 2026 06:41:40 +0000
Message-ID: <539002.rc3600931845@nixpkgs.nixlore.dev>
In-Reply-To: <539002.patch.2006972d1a2e@nixpkgs.nixlore.dev>
References: <539002@nixpkgs.nixlore.dev> <539002.patch.2006972d1a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539002#discussion_r3600931845
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -180,6 +246,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # Point the RequestServer sandbox at the Nix CA bundle via --certificate (see
> +  # caBundle above). Only the browser entry points (Ladybird, WebDriver) accept
> +  # and forward --certificate to the RequestServer child; the other installed
> +  # binaries (js, and the libexec helpers) do not, so wrap only those two.
> +  # Runs after wrapQtAppsHook, so it wraps the already-Qt-wrapped launchers.
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    for program in Ladybird WebDriver; do
> +      if [ -e "$out/bin/$program" ]; then

Why wouldn't they exist? shouldn't we fail loudly if that's the case?
