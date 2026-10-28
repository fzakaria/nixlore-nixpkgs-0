From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.mcp: 2.2.0 -> 2.3.0
Date: Wed, 28 Oct 2026 08:12:00 +0000
Message-ID: <578499.rc4398266013@nixpkgs.nixlore.dev>
In-Reply-To: <578499.rc4392077131@nixpkgs.nixlore.dev>
References: <578499@nixpkgs.nixlore.dev> <578499.rc4392077131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578499#discussion_r4398266013
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-server-filesystem/package.nix b/pkgs/by-name/mc/mcp-server-filesystem/package.nix
> @@ -30,7 +31,13 @@ buildNpmPackage (finalAttrs: {
> [...]
>  
>    npmWorkspace = "src/filesystem";
> -  npmDepsHash = "sha256-psy1XH4DuZu2+tkHpe/bQw3R7uNr8nF5u/AFKoxJeTg=";
> +  npmRoot = ".";
> +
> +  npmDeps = fetchNpmDeps {
> +    inherit (finalAttrs) src;
> +    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";

Fixed !
