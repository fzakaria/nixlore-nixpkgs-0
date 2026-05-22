From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.smpclient: 6.0.0 -> 7.0.1
Date: Fri, 22 May 2026 21:14:26 +0000
Message-ID: <520696.rc3291241741@nixpkgs.nixlore.dev>
In-Reply-To: <520696.rc3290206675@nixpkgs.nixlore.dev>
References: <520696@nixpkgs.nixlore.dev> <520696.rc3290206675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520696#discussion_r3291241741
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smpclient/default.nix b/pkgs/development/python-modules/smpclient/default.nix
> @@ -15,38 +15,42 @@
> [...]
>  
> -  pythonRelaxDeps = [
> -    "bleak"
> -    "smp"
> -  ];
> +  env.HATCH_BUILD_HOOK_VCS_VERSION = version;
> +
> +  pythonRelaxDeps = [ "smp" ];

Done in b5cb6b2 — `smp` now substitutes the version into `pyproject.toml` directly, so the `pythonRelaxDeps = [ "smp" ]` workaround in `smpclient` is no longer needed and was dropped. Thanks!
