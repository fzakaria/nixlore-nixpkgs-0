From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: Refactor to add Darwin support
Date: Fri, 18 Sep 2026 01:26:30 +0000
Message-ID: <535029.rc4042929725@nixpkgs.nixlore.dev>
In-Reply-To: <535029.patch.08699b49e7ff@nixpkgs.nixlore.dev>
References: <535029@nixpkgs.nixlore.dev> <535029.patch.08699b49e7ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535029#discussion_r4042929725
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
> @@ -56,42 +59,59 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    python3
> +    qt6.qtbase
> +    qt6.qttools
> +    qt6.qttranslations
> +  ]
> +  ++ (lib.optionals stdenv.hostPlatform.isLinux [
> +    gdk-pixbuf
>      gtest

issue (blocking): `gtest` is also required on Darwin. The legacy tests are still configured with `SKIP_BUILD_TESTS=ON`, so excluding it makes CMake fall back to fetching GoogleTest and fail with `could not find git for clone of googletest-populate`. Move it into the unconditional inputs:

```diff
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@
   buildInputs = [
+    gtest
     openssl
@@
   ++ (lib.optionals stdenv.hostPlatform.isLinux [
     gdk-pixbuf
-    gtest
     lerc
```

Checked: an `aarch64-darwin` configure-only derivation fails as submitted and completes with only `gtest` restored to `buildInputs`.
