From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: support sqlite3 3.4.0
Date: Sat, 18 Jul 2026 12:12:38 +0000
Message-ID: <542585.rc3608335659@nixpkgs.nixlore.dev>
In-Reply-To: <542585.patch.5b5082d1194e@nixpkgs.nixlore.dev>
References: <542585@nixpkgs.nixlore.dev> <542585.patch.5b5082d1194e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542585#discussion_r3608335659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs/default.nix
> @@ -37,18 +37,19 @@ stdenv.mkDerivation rec {
> [...]
> -      else
> -        return 2
> -      fi
> -    }
> -
> -    ${lib.concatMapAttrsStringSep " || " (_: v: ''_replace "${v.url}" "${v.file}"'') artifacts} || \
> -    (echo "unknown version of sqlcipher, please add to pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs" && cat linux/CMakeLists.txt | grep "https://storage.*" -o && exit 2)
> +    ${lib.optionalString (lib.versionOlder version "0.7.0") ''

```suggestion
    '' + lib.optionalString (lib.versionOlder version "0.7.0") ''
```
This should produce a smaller diff and less indentation
