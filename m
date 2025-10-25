From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Sat, 25 Oct 2025 20:36:34 +0000
Message-ID: <445668.rc2463028010@nixpkgs.nixlore.dev>
In-Reply-To: <445668.rc2455560268@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.rc2455560268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2463028010
X-GitHub-Login: LunNova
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

> although AIUI @Artturin says you should always use callPackage in overlays anyway for splicing reasons, so maybe it would actually be good??

Is there discussion elsewhere about this to follow?
