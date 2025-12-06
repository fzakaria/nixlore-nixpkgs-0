From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Sat, 06 Dec 2025 11:47:44 +0000
Message-ID: <458502.rc2594768406@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2516127852@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2516127852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2594768406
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

Yes, `import "${nixpkgsDirectory}/lib/tests/python"` is IFD because it is _importing_ `lib/tests/python` from the `nixpkgsDirectory` _derivation_.

The problem with IFD is that eval has to pause while it builds the derivation from which to import. This often leads to major performance issues, which is why it is banned in Nixpkgs.

I guess I didn't spot that this is a file you import from when I suggested `pkgs.emptyFile` (and/or I didn't realize `pkgs.emptyFile` is a derivation).
