From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] stdenv/darwin: remove workarounds and do cleanup
Date: Sun, 21 Dec 2025 01:03:58 +0000
Message-ID: <463900.rc2637472866@nixpkgs.nixlore.dev>
In-Reply-To: <463900.rc2637258319@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev> <463900.rc2637258319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900#discussion_r2637472866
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

I thought it was like that because of the issue with `overrideScope` losing `override` not because of bug compatibility.
