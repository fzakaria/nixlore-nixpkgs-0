From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mapillary_tools, mapillary-desktop-uploader: init
Date: Wed, 18 Mar 2026 01:46:05 +0000
Message-ID: <500152.rc2950397864@nixpkgs.nixlore.dev>
In-Reply-To: <500152.patch.be6b6f385621@nixpkgs.nixlore.dev>
References: <500152@nixpkgs.nixlore.dev> <500152.patch.be6b6f385621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500152#discussion_r2950397864
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mapillary_tools/package.nix b/pkgs/by-name/ma/mapillary_tools/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mapillary";
> +    repo = "mapillary_tools";
> +    rev = "v${version}";
> +    hash = "sha256-V9Ear1yYy+yf0pdICDylBAA+hCz9aWDuPuIqRV4qEUQ=";
> +  };

```suggestion
python3Packages.buildPythonApplication (finalAttrs: {
  pname = "mapillary-tools";
  version = "0.14.7";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "mapillary";
    repo = "mapillary_tools";
    tag = "v${finalAttrs.version}";
    hash = "sha256-V9Ear1yYy+yf0pdICDylBAA+hCz9aWDuPuIqRV4qEUQ=";
  };
```
