From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.kicad-netlist-reader: init at 7.0.1
Date: Thu, 26 Nov 2026 10:35:01 +0000
Message-ID: <497957.rc4707070201@nixpkgs.nixlore.dev>
In-Reply-To: <497957.patch.149ba40c74c4@nixpkgs.nixlore.dev>
References: <497957@nixpkgs.nixlore.dev> <497957.patch.149ba40c74c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497957#discussion_r4707070201
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kicad-netlist-reader/default.nix b/pkgs/development/python-modules/kicad-netlist-reader/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "build-backed" "build-backend"
> +  '';

We should have a comment here explaining why this is necessary. If it's just an upstream typo, a link to the upstream issue or pull request would be sufficient; if it's something else, it should be easy to check what the problem actually is.
