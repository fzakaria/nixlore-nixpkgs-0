From: "straight-shoota" <straight-shoota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: add crystal 1_22
Date: Tue, 17 Nov 2026 11:32:29 +0000
Message-ID: <575447.rc4598976933@nixpkgs.nixlore.dev>
In-Reply-To: <575447.patch.ea44ae0cea0d@nixpkgs.nixlore.dev>
References: <575447@nixpkgs.nixlore.dev> <575447.patch.ea44ae0cea0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575447#discussion_r4598976933
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -366,5 +367,13 @@ rec {
>      doCheck = false;
>    };
>  
> -  crystal = crystal_1_21;
> +  crystal_1_22 = generic {
> +    version = "1.22.3";
> +    sha256 = "sha256-UvuuJ18FZm7PGJ0mLskdrOxgRnlVDSl/QL5rQTu7Guc=";
> +    binary = binaryCrystal_1_10;

**note:** A 1.10 compiler is not guaranteed to be able to build Crystal 1.22 due to reduced forward compatibility guarantees (see [RFC 30](https://github.com/crystal-lang/rfcs/blob/master/text/0030-forward-compatibility.md)).
Apparently, it still works here so it should be good for now.

That might not be the case for future releases, though.

I presume the package could use the previous version as stage-0 compiler instead?
That would actually be beneficial because then the built compiler would be more efficient (esp. due to the newer LLVM).
