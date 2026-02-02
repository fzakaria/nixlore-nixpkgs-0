From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splayer: 3.0.0-beta.8.2025 -> 3.0.0-beta.9
Date: Mon, 02 Feb 2026 17:44:57 +0000
Message-ID: <485302.rc2755536187@nixpkgs.nixlore.dev>
In-Reply-To: <485302.patch.1c680df85f08@nixpkgs.nixlore.dev>
References: <485302@nixpkgs.nixlore.dev> <485302.patch.1c680df85f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485302#discussion_r2755536187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splayer/package.nix b/pkgs/by-name/sp/splayer/package.nix
> @@ -73,6 +76,20 @@ stdenv.mkDerivation (finalAttrs: {
>    buildPhase = ''
>      runHook preBuild
>  
> +    # After the pnpm configure, we need to build the binaries of all instances
> +    # of better-sqlite3. It has a native part that it wants to build using a

Please remove the temporary files to avoid extra dependencies on dev outputs.
