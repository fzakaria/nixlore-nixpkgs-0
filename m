From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Sun, 05 Oct 2025 01:25:31 +0000
Message-ID: <446807.rc2404230243@nixpkgs.nixlore.dev>
In-Reply-To: <446807@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#discussion_r2404230243
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thinkpad-scripts/package.nix b/pkgs/by-name/th/thinkpad-scripts/package.nix
> @@ -17,7 +16,7 @@ buildPythonPackage rec {
>      sha256 = "08adx8r5pwwazbnfahay42l5f203mmvcn2ipz5hg8myqc9jxm2ky";
>    };
>  
> -  propagatedBuildInputs = [ setuptools ];
> +  dependencies = with python3Packages; [ setuptools ];

```suggestion
  build-system = with python3Packages; [ setuptools ];
```
