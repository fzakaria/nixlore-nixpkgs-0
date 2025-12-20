From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] stdenv/darwin: remove workarounds and do cleanup
Date: Sat, 20 Dec 2025 18:25:43 +0000
Message-ID: <463900.rc2637262524@nixpkgs.nixlore.dev>
In-Reply-To: <463900.patch.ad2b074402ac@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev> <463900.patch.ad2b074402ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900#discussion_r2637262524
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -1227,27 +1143,40 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
> [...]
> +                    };
> +                    libclang = prevStage."llvmPackages_${llvmVersion}".libclang.override {
> +                      inherit (finalLLVM) libllvm;
> +                    };
> +                    lld = prevStage."llvmPackages_${llvmVersion}".lld.override {
> +                      inherit (finalLLVM) libllvm;
> +                    };
> +                  }

Following on from my previous comment, I believe this means that `(llvmPackages_21.override { }).compiler-rt` is not the same as `llvmPackages_21.compiler-rt`, which seems very surprising.

I think this also means that `(llvmPackages_21.override { libxml2 = …; }).libclang` doesn’t work correctly, because the `prevStage` package set doesn’t get the overrides. `llvmPackages_21.libclang.tests.withoutOptionalFeatures` also seems like it would be incorrect in the presence of various kinds of overrides.

This is bootstrap build avoidance, right? I am wondering if the cure here might not be worse than the disease. It seems difficult to make dependency overrides propagate correctly while keeping things “incorrectly” one stage back in the default case, but maybe there’s a way we can do this closer to the root that would work reliably?
