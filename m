From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: explicitly disable telemetry
Date: Thu, 12 Nov 2026 18:15:37 +0000
Message-ID: <583276.rc4554481204@nixpkgs.nixlore.dev>
In-Reply-To: <583276.rc4545212799@nixpkgs.nixlore.dev>
References: <583276@nixpkgs.nixlore.dev> <583276.rc4545212799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583276#discussion_r4554481204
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

- consistency
- readability
- obvious intent (not a random string, but a CMake boolean argument)
- (somewhat) structured arguments vs unstructured strings
- your version is missing a type specification

cons:
- eval time, but since cmakeBool is already used all over the package I don't think this really makes a differennce
