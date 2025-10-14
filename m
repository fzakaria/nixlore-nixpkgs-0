From: "suicide" <suicide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-solidity-server: fix keytar issue on darwin
Date: Tue, 14 Oct 2025 20:58:34 +0000
Message-ID: <451900.rc2430447931@nixpkgs.nixlore.dev>
In-Reply-To: <451900.rc2430126845@nixpkgs.nixlore.dev>
References: <451900@nixpkgs.nixlore.dev> <451900.rc2430126845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451900#discussion_r2430447931
X-GitHub-Login: suicide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-solidity-server/package.nix b/pkgs/by-name/vs/vscode-solidity-server/package.nix
> @@ -19,7 +21,7 @@ buildNpmPackage {
>  
>    npmDepsHash = "sha256-zXhWtPuiu+CRk712KskuHP4vglogJmFoCak6qWczPFM=";
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config ] ++ lib.optional stdenv.isDarwin [ clang_20 ]; # clang_21 breaks keytar

good catch! I corrected the code and force pushed it.

weird that the singleton version worked, though.
