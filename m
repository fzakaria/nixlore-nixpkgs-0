From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_redumper:_709_=E2=86=92_720,_enable_on_Darwin?=
Date: Sun, 31 May 2026 21:37:22 +0000
Message-ID: <526210.rc3330967066@nixpkgs.nixlore.dev>
In-Reply-To: <526210.patch.88725dae678d@nixpkgs.nixlore.dev>
References: <526210@nixpkgs.nixlore.dev> <526210.patch.88725dae678d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526210#discussion_r3330967066
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
> @@ -2,43 +2,66 @@
> [...]
> -
>    # https://github.com/superg/redumper/blob/main/.github/workflows/cmake.yml
>    cmakeFlags = [
> -    "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"
> -    "-DREDUMPER_VERSION_BUILD=${finalAttrs.version}"
> -    "-DREDUMPER_CLANG_LINK_OPTIONS=" # overrides the '-static' default
> +    "-DREDUMPER_VERSION_BUILD=${finalAttrs.src.tag}"
> +    "-DFETCHCONTENT_SOURCE_DIR_GOOGLETEST=${gtest.src}"

```suggestion
    (lib.cmakeFeature "REDUMPER_VERSION_BUILD" "${finalAttrs.src.tag}")
    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GOOGLETEST" "${gtest.src}")
```
