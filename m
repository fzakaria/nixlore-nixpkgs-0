From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 14:34:58 +0000
Message-ID: <536489.rc3492483040@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3491931530@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3491931530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3492483040
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad/wrapper.nix b/pkgs/by-name/op/openscad/wrapper.nix
> @@ -0,0 +1,39 @@
> [...]
> +  openscadPackages,
> +}:
> +
> +# f can be a list of packages or a function returning a list of packages (e.g. ps: [ ps.bosl2 ])
> +f:
> +
> +let
> +  selectedPackages = if lib.isFunction f then f openscadPackages else f;

I think as future-proofing I will adopt the python3.withPackages approach
