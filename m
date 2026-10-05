From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvino-genai: fix build with GCC 16
Date: Mon, 05 Oct 2026 20:16:18 +0000
Message-ID: <570391.rc4188318525@nixpkgs.nixlore.dev>
In-Reply-To: <570391.patch.0f47e63aafff@nixpkgs.nixlore.dev>
References: <570391@nixpkgs.nixlore.dev> <570391.patch.0f47e63aafff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570391#discussion_r4188318525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-genai/package.nix b/pkgs/by-name/op/openvino-genai/package.nix
> @@ -104,6 +104,11 @@ stdenv.mkDerivation (finalAttrs: {
>      (cmakeFeature "Python3_EXECUTABLE" "${python.interpreter}")
>      (cmakeFeature "OpenVINO_DIR" "${openvino}/runtime/cmake")
>  
> +    # OpenVINO and its consumers target C++17. GCC 16 defaults to C++20, which
> +    # breaks this code with C++20-only changes (stricter aggregate rules and
> +    # char8_t u8 string literals); pin the standard to match upstream.

```suggestion
    # OpenVINO and its consumers target C++17. GCC 16 defaults to C++20, which
    # breaks this code with C++20-only changes; pin the standard to match upstream.
```
