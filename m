From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: init at unstable-2025-01-21
Date: Fri, 13 Feb 2026 17:18:34 +0000
Message-ID: <483141.rc2805264928@nixpkgs.nixlore.dev>
In-Reply-To: <483141.patch.20c34f99dfbd@nixpkgs.nixlore.dev>
References: <483141@nixpkgs.nixlore.dev> <483141.patch.20c34f99dfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483141#discussion_r2805264928
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xl/xla/package.nix b/pkgs/by-name/xl/xla/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +    "png"
> +    "snappy"
> +    "zlib"
> +  ];
> +in
> +(buildBazelPackage.override { stdenv = clangStdenv; }) {
> +  pname = "xla";
> +  inherit version;

```suggestion
  # XLA requires clang 18 -- gcc and newer clang versions (e.g., 21) fail with
  # stricter template syntax checks in xla/tsl/concurrency/async_value_ref.h
  #
  # ABI comptability with other Nixpkgs stdenv-built packages can be confirmed
  # by seeing that
  #
  #   ldd $(nix-build -A xla)/lib/libservice.so 2>/dev/null | grep -E '(libstdc\+\+|libc\+\+)'
  #
  # shows libstdc++ as being linked from gcc.
  clangStdenv = llvmPackages_18.stdenv;

  pythonEnv = python3.withPackages (ps: with ps; [ numpy ]);

  # List of system libraries to use instead of bundled versions
  # Based on TensorFlow and JAX derivations
  # Note: Excluding com_google_absl due to version incompatibilities
  # (XLA expects older abseil with string_view target)
  system_libs = [
    "curl"
    "double_conversion"
    "flatbuffers"
    "gif"
    "jsoncpp_git"
    "libjpeg_turbo"
    "nsync"
    "org_sqlite"
    "png"
    "snappy"
    "zlib"
  ];
in
(buildBazelPackage.override { stdenv = clangStdenv; }) {
  pname = "xla";
  version = "0-unstable-2025-01-21";
```
Why not directly setting the version here?
It doesn't seem to be used anywhere else.
