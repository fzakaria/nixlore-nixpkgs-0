From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.clickhouse-cityhash: fix build for Python 3.13
Date: Mon, 08 Sep 2025 20:19:56 +0000
Message-ID: <440905.rc2331283182@nixpkgs.nixlore.dev>
In-Reply-To: <440905.patch.e71a1ad8da7d@nixpkgs.nixlore.dev>
References: <440905@nixpkgs.nixlore.dev> <440905.patch.e71a1ad8da7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440905#discussion_r2331283182
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickhouse-cityhash/default.nix b/pkgs/development/python-modules/clickhouse-cityhash/default.nix
> @@ -24,6 +25,15 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  patches = [
> +    (fetchpatch {
> +      # Cython 3.1 removed long() function.
> +      # https://github.com/xzkostyan/clickhouse-cityhash/pull/6
> +      url = "https://github.com/thevar1able/clickhouse-cityhash/commit/1109fc80e24cb44ec9ee2885e1e5cce7141c7ad8.patch";
> +      sha256 = "DcmASvDK160IokC5OuZoXpAHKbBOReGs96SU7yW9Ncc=";

nitpick.
```suggestion
      hash = "sha256-DcmASvDK160IokC5OuZoXpAHKbBOReGs96SU7yW9Ncc=";
```
