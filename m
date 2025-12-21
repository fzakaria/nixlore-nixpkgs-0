From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] stdenv/darwin: remove workarounds and do cleanup
Date: Sun, 21 Dec 2025 01:02:50 +0000
Message-ID: <463900.rc2637472573@nixpkgs.nixlore.dev>
In-Reply-To: <463900.rc2637262524@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev> <463900.rc2637262524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900#discussion_r2637472573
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

I see what you’re saying with `llvmPackages.override { }` not being equal to `llvmPackages`, but `llvmPackages.overrideScope (_: _: { })` is identical except for the attributes that `overrideScope` drops. Even if we overlay nothing, `scope.overrideScope (_: _: { })` will not equal `scope`. It should, but fixing that is outside the scope of this PR.
