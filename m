From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zenoh: 1.9.0 -> 1.10.0
Date: Sun, 16 Aug 2026 21:47:49 +0000
Message-ID: <553427.rc3792899563@nixpkgs.nixlore.dev>
In-Reply-To: <553427.rc3792748232@nixpkgs.nixlore.dev>
References: <553427@nixpkgs.nixlore.dev> <553427.rc3792748232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553427#discussion_r3792899563
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zenoh/default.nix b/pkgs/development/python-modules/zenoh/default.nix
> @@ -9,21 +9,26 @@
> [...]
> +    hash = "sha256-gCdiJ7FoBa5oHQJJ9Alhl+3Zei2FwYMXOqIaBzN+hh0=";
>    };
>  
> +  preConfigure = ''
> +    substituteInPlace ./pyproject.toml --replace \
> +      'name = "eclipse-zenoh"' 'name = "zenoh"'
> +  '';
> +

What gets named differently is the metadata (`zenoh-1.10.0.dist-info` vs. `eclipse-zenoh-1.10.0.dist-info`). 
How does that get used by packages pulling in zenoh? Would this break setup-tools in nix a build?
