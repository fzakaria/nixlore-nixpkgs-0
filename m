From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.kicad-netlist-reader: init at 7.0.1
Date: Fri, 27 Nov 2026 13:52:56 +0000
Message-ID: <497957.rc4720202624@nixpkgs.nixlore.dev>
In-Reply-To: <497957.rc4707070201@nixpkgs.nixlore.dev>
References: <497957@nixpkgs.nixlore.dev> <497957.rc4707070201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497957#discussion_r4720202624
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

@Guelakais  The comment you've added is useful, but it doesn't address the key point, which I see @drupol made as well: the only time we should be patching things in Nixpkgs (either with a patch file or `substituteInPlace` or similar) is if it:

- solves problems unique to packaging in Nixpkgs,
- cannot be fetched easily, or
- has a high chance to disappear in the future due to unstable or unreliable URLs

(from https://github.com/NixOS/nixpkgs/tree/master/pkgs#vendoring-patches)

This change, whether using `substituteInPlace` or a patch file, doesn't fit any of these three cases, so we should reference the upstream fix.
