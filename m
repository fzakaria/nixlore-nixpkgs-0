From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Thu, 28 May 2026 02:38:38 +0000
Message-ID: <522847.rc3315027622@nixpkgs.nixlore.dev>
In-Reply-To: <522847.patch.481208bdff2d@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.patch.481208bdff2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3315027622
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3917,31 +3930,23 @@ with pkgs;
> [...]
> +    cc = callPackage ../development/compilers/gnat-bootstrap { majorVersion = "13"; };
> +    isAlireGNAT = true;
> +  };
> +
> +  gnat-bootstrap14 = wrapCCWith {
> +    cc = callPackage ../development/compilers/gnat-bootstrap { majorVersion = "14"; };
> +    isAlireGNAT = true;
> +  };

I love dropping the dropping of `bintoolsDualAs` here. It should make updating cctools easier (since Apple dropped `gas` from the version after what we have in Nixpkgs).
