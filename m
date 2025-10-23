From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Thu, 23 Oct 2025 15:15:25 +0000
Message-ID: <445668.rc2455560268@nixpkgs.nixlore.dev>
In-Reply-To: <445668.patch.9106b7cd224f@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.patch.9106b7cd224f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2455560268
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -466,87 +466,91 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
> [...]
> +                  isFromBootstrapFiles = true;
> +                };
> +              };
> +            }
> +          ))
> +          // {
> +            inherit (super.llvmPackages) override;
> +          };

I think I lost track of what the plan is with these. This will mean that `llvmPackages.override { }` will produce `super.llvmPackages`, without the overrides from this stage. That may be required for rebuild avoidance, of course, but do we know what we’re going to do for eating the rebuilds? It seems quite important for the final `llvmPackages.override` after the bootstrap to behave correctly, and to correctly override the *overridden* scope.

I guess this is an existing problem – `clang != (llvmPackages.override { }).stdenv` on Darwin right now, which is quite distressing. But we really ought to fix that, so I’m just checking if we know how we’re going to. @ShamrockLee’s proposal for a general solution to composable overrides seems sound, and I’ve spent an inordinate amount of time thinking about how this stuff should look lately myself. But we should have a short‐term solution for `llvmPackages` at least, when we’re switching over how that scope is assembled.

I think that `llvmPackages = callPackage (lib.mirrorFunctionArgs llvmPackages.override (args: (llvmPackages.override args).overrideScope …));` might work, at the expense of being quite horrendous – although AIUI @Artturin says you should always use `callPackage` in overlays anyway for splicing reasons, so maybe it would actually be good?? I suppose this is analogous to the way `overrideResult` works, which would more directly be `llvmPackages = lib.makeOverridable (lib.mirrorFunctionArgs llvmPackages.override (args: (llvmPackages.override args).overrideScope …))`. I frankly have no clue which one would be better and hope one of the people I just pinged has a better idea :)

We could abstract this into an `overrideLlvmPackages` function in this file. This is certainly a problem we need to solve more generally, for overriding LLVM to work well, let alone many other cases where our overrides system falls down. Motivation to keep working on my related grant plans…
