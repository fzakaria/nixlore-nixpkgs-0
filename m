From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Sun, 05 Oct 2025 01:22:57 +0000
Message-ID: <446807.rc2404229697@nixpkgs.nixlore.dev>
In-Reply-To: <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev> <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#discussion_r2404229697
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nx/nxdomain/package.nix b/pkgs/by-name/nx/nxdomain/package.nix
> @@ -16,9 +14,9 @@ buildPythonApplication rec {
>      sha256 = "0va7nkbdjgzrf7fnbxkh1140pbc62wyj86rdrrh5wmg3phiziqkb";
>    };
>  
> -  propagatedBuildInputs = [ dnspython ];
> +  dependencies = with python3Packages; [ dnspython ];

```suggestion
  build-system = with python3Packages; [ setuptools ];

  dependencies = with python3Packages; [ dnspython ];
```
