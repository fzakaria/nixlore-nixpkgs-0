From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinycdb: 0.80 -> 0.81
Date: Thu, 11 Sep 2025 14:14:49 +0000
Message-ID: <441186.rc2341084412@nixpkgs.nixlore.dev>
In-Reply-To: <441186.patch.ac07f6aa8e8f@nixpkgs.nixlore.dev>
References: <441186@nixpkgs.nixlore.dev> <441186.patch.ac07f6aa8e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441186#discussion_r2341084412
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinycdb/package.nix b/pkgs/by-name/ti/tinycdb/package.nix
> @@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      mkdir -p $dev/lib $out/bin
>      mv $out/lib/libcdb.a $dev/lib
> -    rmdir $out/lib
> +    rm --recursive $out/lib

`rmdir` only succeeds if the folder is empty. What is this command now deleting? Is it needed?
