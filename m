From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packmol: init at 20.15.2
Date: Tue, 30 Dec 2025 00:20:20 +0000
Message-ID: <474974.rc2651980661@nixpkgs.nixlore.dev>
In-Reply-To: <474974.patch.9c1fab2b2d16@nixpkgs.nixlore.dev>
References: <474974@nixpkgs.nixlore.dev> <474974.patch.9c1fab2b2d16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474974#discussion_r2651980661
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packmol/package.nix b/pkgs/by-name/pa/packmol/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +    # In Nix, since gfortran is in nativeBuildInputs, it is already in your $PATH.
> +    # We just pass the name 'gfortran' instead of the full store path.
> +    ./configure gfortran
> +    runHook postConfigure
> +  '';

Can this be?
```suggestion
  configureFlags = [
    "./configure gfortran"
  ];
```
