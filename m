From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] stdenv/darwin: remove workarounds and do cleanup
Date: Sat, 20 Dec 2025 18:20:33 +0000
Message-ID: <463900.rc2637259966@nixpkgs.nixlore.dev>
In-Reply-To: <463900.patch.ad2b074402ac@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev> <463900.patch.ad2b074402ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900#discussion_r2637259966
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -1227,27 +1143,40 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
> [...]
> +                    # - llvmPackages.stdenv.cc
> +                    # - llvmPackages.systemLibcxxClang.
> +                    # - llvmPackages.clang
> +                    # - stdenv.cc
> +                    systemLibcxxClang = prevStage."llvmPackages_${llvmVersion}".systemLibcxxClang.override {
> +                      cc = finalLLVM.clang-unwrapped;
> +                    };
> +                  }

Do we definitely want this to be `//` and not `.overrideScope`? Again it seems like `llvmPackages.override { }` and `llvmPackages.overrideScope { }` should both be identical to `llvmPackages`.
