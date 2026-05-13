From: "Ra77a3l3-jar" <Ra77a3l3-jar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgit: init at 1.1.3
Date: Wed, 13 May 2026 14:26:50 +0000
Message-ID: <518355.rc3235044268@nixpkgs.nixlore.dev>
In-Reply-To: <518355.rc3226836496@nixpkgs.nixlore.dev>
References: <518355@nixpkgs.nixlore.dev> <518355.rc3226836496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518355#discussion_r3235044268
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgit/package.nix b/pkgs/by-name/pk/pkgit/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  git,
> +  makeWrapper,
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +
> +buildNimPackage (finalAttrs: {
> +  __structuredAttrs = true;

without _structuredAttrs the CI nixpkg-vet fails. I found it s required for all new packages inside the docs under `doc/stdenv/`.  The preBuild/postBuild are needed because of a bug (NixOS/nix#14847) where variables are declared and not exported, so nim_builder using getEnv cant read them.
