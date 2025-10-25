From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Sat, 25 Oct 2025 18:04:45 +0000
Message-ID: <445668.rc2462974833@nixpkgs.nixlore.dev>
In-Reply-To: <445668.rc2455560268@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.rc2455560268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2462974833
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

I feel okay about this plan for now.
