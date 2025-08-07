From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.langgraph-runtime-inmem: init at 0.6.8
Date: Thu, 07 Aug 2025 00:46:28 +0000
Message-ID: <431562.rc2258607843@nixpkgs.nixlore.dev>
In-Reply-To: <431562.rc2258516341@nixpkgs.nixlore.dev>
References: <431562@nixpkgs.nixlore.dev> <431562.rc2258516341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431562#discussion_r2258607843
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix b/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  # 1.5.24 (now 1.5.25) only affects non-cpython builds
> +  # upgrade: https://github.com/NixOS/nixpkgs/pull/431547
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "blockbuster>=1.5.24,<2.0.0" \
> +     "blockbuster>=1.5.23,<2.0.0"
> +  '';

The `substituteInPlace` shows exactly what constraint I'm relaxing, hence it's self-documenting. It's not clear what `pythonRelaxDeps` does to the dependency spec so I chose to narrow the change as much as possible.

I've been asked more frequently to change `pythonRelaxDeps` -> `substituteInPlace` (or a `.patch` file) more often than the other way around. Has something changed? 

I couldn't find any evidence of a treewide change except for #402181 (13 packages, with one that replaces `substituteInPlace` with `pythonRelaxDeps`) and no specific "use this and not that" notes in the documentation for this.
