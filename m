From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygraphviz: unbreak on Darwin
Date: Mon, 13 Jul 2026 21:11:48 +0000
Message-ID: <541182.rc3574176705@nixpkgs.nixlore.dev>
In-Reply-To: <541182.rc3570100872@nixpkgs.nixlore.dev>
References: <541182@nixpkgs.nixlore.dev> <541182.rc3570100872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541182#discussion_r3574176705
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygraphviz/default.nix b/pkgs/development/python-modules/pygraphviz/default.nix
> @@ -11,6 +12,10 @@
>    pytest,
>  }:
>  
> +let
> +  # TODO: remove once #540793 makes it to master

`diffoscope`, which I have in my config, depends on this package. From [a quick code search](https://github.com/search?q=diffoscope+language%3ANix++NOT+path%3A%2F%5Epkgs%5C%2F%2F+NOT+path%3A%2F%5Ehydra-provisioner%5C%2F%2F++NOT+path%3A%2F%5Ebuild%5C%2F%2F+NOT+path%3A%2F%5Edelft%5C%2F%2F&type=code), it seems others do too.
