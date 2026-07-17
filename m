From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayshot: add manpages
Date: Fri, 17 Jul 2026 16:23:28 +0000
Message-ID: <542651.rc3604630283@nixpkgs.nixlore.dev>
In-Reply-To: <542651.rc3603880659@nixpkgs.nixlore.dev>
References: <542651@nixpkgs.nixlore.dev> <542651.rc3603880659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542651#discussion_r3604630283
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
> @@ -36,6 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    cargoHash = "sha256-J7ZKWx258bBCNBd061aCeKgTdcWMUF4yzAiIa9l8ZRA=";
>  
>    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installManPage docs/wayshot.1.scd docs/wayshot.5.scd docs/wayshot.7.scd

installManPage doesn't but installShellFiles does require wayshot binary (but that's from PR #539714 that already got merged). afaik this is the standard approach
