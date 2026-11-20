From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ament-cmake: init at 2.9.0, python3Packages.ament-index-python: init at 1.14.0, ament-lint: init at 0.21.0
Date: Fri, 20 Nov 2026 16:46:30 +0000
Message-ID: <517456.rc4645146113@nixpkgs.nixlore.dev>
In-Reply-To: <517456.patch.96c4c19e6638@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev> <517456.patch.96c4c19e6638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456#discussion_r4645146113
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ament-index-python/default.nix b/pkgs/development/python-modules/ament-index-python/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    argcomplete
> +  ];
> +
> +  # avoid 'Duplicate module named "ament_index_python"'
> +  # because ament_index_python/__init__.py + build/lib/ament_index_python/__init__.py
> +  preCheck = ''
> +    touch build/AMENT_IGNORE
> +  '';

That problem you describe makes sense, but how on earth does touching a file with that name solve it? I don't need an essay but just a quick snippet (ideally taken from upstream docs/comments if they have any) describing the mechanism would be very helpful.
