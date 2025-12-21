From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] stdenv/darwin: remove workarounds and do cleanup
Date: Sun, 21 Dec 2025 00:42:30 +0000
Message-ID: <463900.rc2637462242@nixpkgs.nixlore.dev>
In-Reply-To: <463900.rc2637259966@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev> <463900.rc2637259966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900#discussion_r2637462242
X-GitHub-Login: reckenrode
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

It’s in the `overrideScope`.
