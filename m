From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: explicitly disable telemetry
Date: Thu, 12 Nov 2026 01:40:26 +0000
Message-ID: <583276.rc4545212799@nixpkgs.nixlore.dev>
In-Reply-To: <583276.patch.5ea991869aef@nixpkgs.nixlore.dev>
References: <583276@nixpkgs.nixlore.dev> <583276.patch.5ea991869aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583276#discussion_r4545212799
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -298,6 +298,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "onnxruntime_USE_MIGRAPHX" rocmSupport)
>      (lib.cmakeBool "onnxruntime_USE_COREML" coremlSupport)
>      (lib.cmakeBool "onnxruntime_ENABLE_LTO" (!cudaSupport || cudaPackages.cudaOlder "12.8"))
> +    "-Donnxruntime_USE_TELEMETRY=OFF"

```suggestion
    (lib.cmakeBool "onnxruntime_USE_TELEMETRY" false)
```
please be consistent with the rest of the package and use `lib.cmakeBool`
