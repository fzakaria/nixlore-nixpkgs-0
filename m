From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Tue, 11 Nov 2025 23:20:31 +0000
Message-ID: <458502.rc2516127852@nixpkgs.nixlore.dev>
In-Reply-To: <458502.patch.df34a62bb4f7@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.patch.df34a62bb4f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2516127852
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/python/default.nix b/lib/tests/python/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +{
> +  pkgs ? import ../../.. { },
> +  lib ? pkgs.lib,
> +}:
> +let
> +  allBytesExceptNullPath = ../../byte-to-hex-table/all-bytes-except-null.bin;
> +  allBytesExceptNullData = lib.strings.readFile allBytesExceptNullPath;
> +  emptyFilePath = ./empty-file.bin;

We already have `emptyFile` (i.e. `pkgs.emptyFile`). We don't need to commit another empty file into nixpkgs.
