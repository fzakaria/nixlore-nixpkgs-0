From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtabmap: split dev output
Date: Thu, 01 Oct 2026 14:16:07 +0000
Message-ID: <569009.rc4156428614@nixpkgs.nixlore.dev>
In-Reply-To: <569009.patch.918596c8d394@nixpkgs.nixlore.dev>
References: <569009@nixpkgs.nixlore.dev> <569009.patch.918596c8d394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569009#discussion_r4156428614
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
> @@ -53,12 +58,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +    # Install headers under CMAKE_INSTALL_INCLUDEDIR so they land in dev, and
> +    # the exported targets point there rather than at a stale $out/include.
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail \
> +        "set(INSTALL_INCLUDE_DIR include/" \
> +        "set(INSTALL_INCLUDE_DIR \''${CMAKE_INSTALL_INCLUDEDIR}/"
>    '';

```suggestion
postPatch =
  # Fix boost 1.89 compatibility
  ''
    substituteInPlace CMakeLists.txt \
      --replace-fail \
        "find_package(Boost COMPONENTS thread filesystem system program_options date_time chrono timer serialization REQUIRED)" \
        "find_package(Boost COMPONENTS thread filesystem program_options date_time chrono timer serialization REQUIRED)"
  ''
  # Install headers under CMAKE_INSTALL_INCLUDEDIR so they land in dev, and
  # the exported targets point there rather than at a stale $out/include.
  + ''
    substituteInPlace CMakeLists.txt \
      --replace-fail \
        "set(INSTALL_INCLUDE_DIR include/" \
        "set(INSTALL_INCLUDE_DIR \''${CMAKE_INSTALL_INCLUDEDIR}/"
 '';
```
