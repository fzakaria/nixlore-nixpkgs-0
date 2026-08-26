From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino-genai: add riscv64-linux support
Date: Wed, 26 Aug 2026 10:36:01 +0000
Message-ID: <556147.rc3861908683@nixpkgs.nixlore.dev>
In-Reply-To: <556147.patch.844eb59dc4e8@nixpkgs.nixlore.dev>
References: <556147@nixpkgs.nixlore.dev> <556147.patch.844eb59dc4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556147#discussion_r3861908683
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-genai/package.nix b/pkgs/by-name/op/openvino-genai/package.nix
> @@ -195,7 +196,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # GoogleTestVerification.UninstantiatedParameterizedTestSuite<*>, so
>      # exclude that verification check for these two suites.
>      ./tests/cpp/tests_continuous_batching \
> -      --gtest_filter="-GoogleTestVerification.UninstantiatedParameterizedTestSuite*"
> +      --gtest_filter="-GoogleTestVerification.UninstantiatedParameterizedTestSuite*${lib.optionalString stdenv.hostPlatform.isRiscV64 ":TestCacheManager.*:TestLinearAttentionCacheManager.*:TestCacheOrchestratorHybrid.*:TestModelRunnerLinearAttentionPaging.*:TestScheduler.*:VariousSchedulerConfigs/*:SliceBeforeMatmul.*:GatherBeforeMatmul.*"}"

Maybe this could use `lib.concatStringsSep`?
