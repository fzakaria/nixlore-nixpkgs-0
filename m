From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Sun, 05 Oct 2025 01:20:59 +0000
Message-ID: <446807.rc2404229259@nixpkgs.nixlore.dev>
In-Reply-To: <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev> <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#discussion_r2404229259
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-visualize/package.nix b/pkgs/by-name/ni/nix-visualize/package.nix
> @@ -27,9 +22,9 @@ python.pkgs.buildPythonApplication {
>        --prefix PATH : ${lib.makeBinPath [ nix ]}
>    '';
>  
> -  nativeBuildInputs = [ setuptools ];
> +  nativeBuildInputs = with python3Packages; [ setuptools ];

```suggestion
  build-system = with python3Packages; [ setuptools ];
```
