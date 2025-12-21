From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] stdenv/darwin: remove workarounds and do cleanup
Date: Sun, 21 Dec 2025 01:06:30 +0000
Message-ID: <463900.rc2637473682@nixpkgs.nixlore.dev>
In-Reply-To: <463900.rc2637262524@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev> <463900.rc2637262524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900#discussion_r2637473682
X-GitHub-Login: reckenrode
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

Thinking about the “correct” way to do the bootstrap, it might be to drop the overlays completely and make `buildPackages` equal to `prevStage`. You’d probably need to do that a few times to go from the bootstrap tools to the final stage package set (assuming you want the final stage package set built with “its” compiler and not with the bootstrap one). That’s way outside the scope of this PR, and I’d prefer to work on other Darwin stuff before even messing with something like that.
