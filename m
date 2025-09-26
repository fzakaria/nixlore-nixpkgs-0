From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow: 2.19.0 -> 2.20.0
Date: Fri, 26 Sep 2025 23:37:35 +0000
Message-ID: <436579.rc2383671242@nixpkgs.nixlore.dev>
In-Reply-To: <436579.rc2383650565@nixpkgs.nixlore.dev>
References: <436579@nixpkgs.nixlore.dev> <436579.rc2383650565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436579#discussion_r2383671242
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -195,7 +195,7 @@ effectiveStdenv.mkDerivation rec {
>      (lib.cmakeFeature "ONNX_CUSTOM_PROTOC_EXECUTABLE" (lib.getExe protobuf))
>      (lib.cmakeBool "onnxruntime_BUILD_SHARED_LIB" true)
>      (lib.cmakeBool "onnxruntime_BUILD_UNIT_TESTS" doCheck)
> -    (lib.cmakeBool "onnxruntime_USE_FULL_PROTOBUF" false)
> +    (lib.cmakeBool "onnxruntime_USE_FULL_PROTOBUF" true)

If I get rid of it, everything builds fine... except `frigate` :')
I tried with and without the `onnxruntime` override patch. I also tried to change the `protobuf` version to 31.1 (seeing https://github.com/tensorflow/tensorflow/blob/5a88e9c8586c23facc615c5a58908c5b7ec0241e/tensorflow/workspace2.bzl#L401), but none of that worked.
