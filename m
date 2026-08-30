From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcpomatic: init at 2.19.1
Date: Sun, 30 Aug 2026 01:35:12 +0000
Message-ID: <554828.rc3888176507@nixpkgs.nixlore.dev>
In-Reply-To: <554828.patch.678438680f2b@nixpkgs.nixlore.dev>
References: <554828@nixpkgs.nixlore.dev> <554828.patch.678438680f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554828#discussion_r3888176507
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcpomatic/package.nix b/pkgs/by-name/dc/dcpomatic/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +}:
> +let
> +  libcxml = import ./libcxml.nix args;
> +  leqm-nrt = import ./leqm-nrt.nix args;
> +  asdcplib = import ./asdcplib.nix args;
> +  libttf = import ./libttf.nix args;
> +  libsub = import ./libsub.nix (args // { inherit libcxml; });
> +  libdcp = import ./libdcp.nix (args // { inherit libcxml asdcplib; });

Please use callPackage to support cross compilation better
