From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix Python 3.14 support, drop broken marker
Date: Mon, 17 Aug 2026 21:48:02 +0000
Message-ID: <551898.rc3799059848@nixpkgs.nixlore.dev>
In-Reply-To: <551898.patch.83cb3b3209cb@nixpkgs.nixlore.dev>
References: <551898@nixpkgs.nixlore.dev> <551898.patch.83cb3b3209cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551898#discussion_r3799059848
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
> @@ -108,6 +108,12 @@ stdenv.mkDerivation (finalAttrs: {
>      echo "set(PROTOC_PRG $(type -p protoc))" > cmake/host.cmake
>      substituteInPlace CMakeLists.txt \
>        --replace-fail 'set(BUILD_protobuf_matchers ON)' 'set(BUILD_protobuf_matchers OFF)'
> +
> +    # pkg_resources (setuptools) has since dropped this API; the import is
> +    # unused dead code in this script (parse_version is never called), so
> +    # just drop it instead of reaching for a replacement.
> +    substituteInPlace examples/contrib/check_dependencies.py \

```suggestion
  ''
  # pkg_resources (setuptools) has since dropped this API; the import is
  # unused dead code in this script (parse_version is never called), so
  # just drop it instead of reaching for a replacement.
  + ''
    substituteInPlace examples/contrib/check_dependencies.py \
```
Prefer leaving comments out of nix strings.

Also:
> pkg_resources was dropped from setuptools and is unused in this file

would have been more effective and shorter.

When LLMs write comments:
1. Ask yourself if you understood what it means
2. Try to rephrase it in a shorter manner

I say this, but I sometimes also find myself being lazy. I still think we should try to strive towards such healthy habits.
