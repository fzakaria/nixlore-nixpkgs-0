From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: add passthru & improve installPhase
Date: Fri, 10 Apr 2026 23:16:31 +0000
Message-ID: <508532.rc3067110499@nixpkgs.nixlore.dev>
In-Reply-To: <508532.rc3064877033@nixpkgs.nixlore.dev>
References: <508532@nixpkgs.nixlore.dev> <508532.rc3064877033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508532#discussion_r3067110499
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -117,37 +125,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      ''
> -        runHook preInstall
> +    ''
> +      runHook preInstall
>  
> -      ''
> -      + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      ${lib.optionalString stdenv.hostPlatform.isDarwin ''

If it's equivalent, then there's no reason to touch it.

I don't think there's a document or a rule that would say one version or another is better, but in general, I suggest to avoid stylistic changes for the sake of it.
