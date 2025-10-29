From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hoomd-blue: 2.3.4 -> 6.0.0, unbreak
Date: Wed, 29 Oct 2025 21:41:50 +0000
Message-ID: <448353.rc2475611321@nixpkgs.nixlore.dev>
In-Reply-To: <448353.rc2472724962@nixpkgs.nixlore.dev>
References: <448353@nixpkgs.nixlore.dev> <448353.rc2472724962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448353#discussion_r2475611321
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
> @@ -1,69 +1,69 @@
> [...]
>    pkgconfig,
>    python,
> -  mpi ? null,
> +  # true or false to enable/disable; null to use upstream defaults
> +  withHpmc ? null,
> +  withMd ? null,
> +  withMetal ? null,
> +  withMpcd ? null,

More complex: the defaults depend on the size of various types, and on the GPU platform.
