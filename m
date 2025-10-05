From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Sun, 05 Oct 2025 01:19:18 +0000
Message-ID: <446807.rc2404228813@nixpkgs.nixlore.dev>
In-Reply-To: <446807@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#discussion_r2404228813
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fortls/package.nix b/pkgs/by-name/fo/fortls/package.nix
> @@ -19,9 +16,9 @@ buildPythonApplication rec {
>      hash = "sha256-cUZBr+dtTFbd68z6ts4quIPp9XYMikUBrCq+icrZ1KU=";
>    };
>  
> -  nativeBuildInputs = [ setuptools-scm ];
> +  nativeBuildInputs = with python3Packages; [ setuptools-scm ];

```suggestion
  build-system = with python3Packages; [ setuptools-scm ];
```
