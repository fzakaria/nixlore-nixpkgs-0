From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 22:47:30 +0000
Message-ID: <591060.rc4792637685@nixpkgs.nixlore.dev>
In-Reply-To: <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.patch.5fcab1db99df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4792637685
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/fixpoint.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/fixpoint.nix
> @@ -0,0 +1,50 @@
> [...]
> +    license = lib.licenses.bsd3;
> +  };
> +in
> +runCommand "ghc-6.2.2-fixpoint" { inherit meta; } ''
> +  s2=${stage2.hc}/stage2 s3=${stage3.hc}/stage3
> +  s4=${stage4.hc}/stage4 s5=${stage5}/stage5
> +  hcs=$(cd "$s2" && find . -name '*.hc' | sort)
> +  test $(echo "$hcs" | wc -l) = 220

Again, another magic number that could probably just be derived automatically inside the normal drv
