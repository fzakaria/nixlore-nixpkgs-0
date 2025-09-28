From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.questionary: 2.1.0 -> 2.1.1
Date: Sun, 28 Sep 2025 01:00:45 +0000
Message-ID: <438375.rc2384415833@nixpkgs.nixlore.dev>
In-Reply-To: <438375.rc2331181831@nixpkgs.nixlore.dev>
References: <438375@nixpkgs.nixlore.dev> <438375.rc2331181831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438375#discussion_r2384415833
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
> @@ -18,29 +18,31 @@ let
> [...]
>      owner = "codypiersall";
>      repo = "pynng";
>      rev = "2179328f8a858bbb3e177f66ac132bde4a5aa859";
> -    sha256 = "sha256-TxIVcqc+4bro+krc1AWgLdZKGGuQ2D6kybHnv5z1oHg=";
> +    hash = "sha256-TxIVcqc+4bro+krc1AWgLdZKGGuQ2D6kybHnv5z1oHg=";
>    };
>  
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.8.1";

Because of this:

```bash
       >   File "/nix/store/wjncbjj9g21a04ms4p3k2p7dhdik86yy-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/version.py", line 202, in __init__
       >     raise InvalidVersion(f"Invalid version: {version!r}")
       > packaging.version.InvalidVersion: Invalid version: '0.8.1-unstable-2025-05-14'
``
