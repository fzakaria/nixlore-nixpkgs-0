From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] stdenv/darwin: remove workarounds and do cleanup
Date: Sun, 21 Dec 2025 01:38:22 +0000
Message-ID: <463900.rc2637484136@nixpkgs.nixlore.dev>
In-Reply-To: <463900.rc2637258319@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev> <463900.rc2637258319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900#discussion_r2637484136
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -549,7 +499,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
>              }
>            ))
>            // {
> -            inherit (super.llvmPackages) override;
> +            inherit (super."llvmPackages_${llvmVersion}") override;
>            };

I pushed a commit that incorporates the second fix. `llvmPackages.override { }` should equal `llvmPackages`, and `llvmPackages.overrideScope (_: _: { })` should equal it modulo the lost `override` issue.
