From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: 0.20.4 -> 0.22.2
Date: Wed, 02 Sep 2026 21:01:36 +0000
Message-ID: <559245.rc3918618801@nixpkgs.nixlore.dev>
In-Reply-To: <559245.rc3918170135@nixpkgs.nixlore.dev>
References: <559245@nixpkgs.nixlore.dev> <559245.rc3918170135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559245#discussion_r3918618801
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blueprint-compiler/package.nix b/pkgs/by-name/bl/blueprint-compiler/package.nix
> @@ -16,20 +16,27 @@
> [...]
>    '';
>  
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix PYTHONPATH : "$out/${python3.sitePackages}"
> +      --prefix PYTHONPATH : "${python3.pkgs.makePythonPath [ python3.pkgs.pygobject3 ]}"
> +    )
> +  '';

Yes, I'll try this.
