From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Tue, 26 May 2026 15:20:22 +0000
Message-ID: <522847.rc3304858192@nixpkgs.nixlore.dev>
In-Reply-To: <522847.rc3293951084@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.rc3293951084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3304858192
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3842,9 +3842,12 @@ with pkgs;
> [...]
> -          && stdenv.buildPlatform.isx86_64
>          then
> -          overrideCC stdenv gnat-bootstrap14
> +          stdenv.override {
> +            cc = gnat-bootstrap14;
> +            allowedRequisites = null;
> +            extraBuildInputs = lib.optional stdenv.hostPlatform.isDarwin clang.cc;
> +          }

Can we consider replacing this with overriding `gccStdenv`? Just seems to be a clearer way to express what we're doing, and then we don't have to duplicate the extraBuildInputs for `clang.cc` everywhere. Something like:
```
overrideCC gccStdenv gnat-bootstrap14
```
