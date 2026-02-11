From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-source: init
Date: Wed, 11 Feb 2026 02:52:25 +0000
Message-ID: <482877.rc2791184625@nixpkgs.nixlore.dev>
In-Reply-To: <482877.patch.33c711cb9545@nixpkgs.nixlore.dev>
References: <482877@nixpkgs.nixlore.dev> <482877.patch.33c711cb9545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482877#discussion_r2791184625
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12838,6 +12881,8 @@ with pkgs;
>  
>    dart = callPackage ../development/compilers/dart { };
>  
> +  dart-source = callPackage ../development/compilers/dart/source { };

Need to do the inherit trick so nixpkgs-vet is happy.
```suggestion
  inherit ({
    dart-source = callPackage ../development/compilers/dart/source { };
  }) dart-source;
```

Be sure to nixfmt it.
