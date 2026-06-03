From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.asn1ate: migrate to pyproject
Date: Wed, 03 Jun 2026 23:39:38 +0000
Message-ID: <527557.rc3352543444@nixpkgs.nixlore.dev>
In-Reply-To: <527557.patch.e342d0e0a288@nixpkgs.nixlore.dev>
References: <527557@nixpkgs.nixlore.dev> <527557.patch.e342d0e0a288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527557#discussion_r3352543444
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asn1ate/default.nix b/pkgs/development/python-modules/asn1ate/default.nix
> @@ -3,21 +3,24 @@
> [...]
>      owner = "schneider-electric";
>      repo = "asn1ate";
>    };
>  
> -  propagatedBuildInputs = [ pyparsing ];
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ pyparsing ];

```suggestion
  pythonImportsCheck = [ "asn1ate" ];
```
