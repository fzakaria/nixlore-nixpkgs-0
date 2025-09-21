From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetuml: init at 3.9
Date: Sun, 21 Sep 2025 22:39:41 +0000
Message-ID: <445085.rc2366424129@nixpkgs.nixlore.dev>
In-Reply-To: <445085.patch.ca1deead6800@nixpkgs.nixlore.dev>
References: <445085@nixpkgs.nixlore.dev> <445085.patch.ca1deead6800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445085#discussion_r2366424129
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetuml/package.nix b/pkgs/by-name/je/jetuml/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  };
> +
> +  dontUnpack = true;
> +
> +  buildInputs = [
> +    jdkWithFX
> +    makeWrapper
> +  ];

So `buildInputs` are basically "the stuff you input into the build, that will eventually run on the target machine". Since `makeBinaryWrapper` runs on the build machine, it must be put in `nativeBuildInputs` which is "things that run on the build machine, but can make things for the target machine"

Also all `mkDerivation` stuff should use `strictDeps` now. 
```suggestion
  strictDeps = true;
  nativeBuildInputs = [
    makeBinaryWrapper
  ];
```
