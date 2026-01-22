From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] Reapply "onnxruntime,python3.pkgs.onnxruntime: fix runtime w/ glibc-2.42"
Date: Thu, 22 Jan 2026 09:43:59 +0000
Message-ID: <482435.rc2716113317@nixpkgs.nixlore.dev>
In-Reply-To: <482435.rc2715982055@nixpkgs.nixlore.dev>
References: <482435@nixpkgs.nixlore.dev> <482435.rc2715982055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482435#discussion_r2716113317
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -317,26 +317,28 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> -        rocmPackages.rocthrust
> -      ];
> -    }
> -    // lib.optionalAttrs effectiveStdenv.hostPlatform.isMusl {
> -      NIX_CFLAGS_COMPILE = "-DFLATBUFFERS_LOCALE_INDEPENDENT=0";
> -      GTEST_FILTER = "*:-ContribOpTest.StringNormalizer*";
> -    };
> +  env = {

> Theoretically this should no longer be necessary in _onnxruntime_ derivation, while it still continues to be necessary in _python3.pkgs.onnxruntime_? Is there any other run-time use of onnxruntime we can use to confirm or debunk the need of this?

I tried applying it only in `python3Packages.onnxruntime`, but I got the same failure. It seems like it is actually necessary in the `onnxruntime` derivation to ensure that `python3Packages.onnxruntime` will build.
