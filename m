From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: Use `finalAttrs` pattern, fix `meta.changelog`
Date: Sun, 27 Sep 2026 21:55:32 +0000
Message-ID: <510073.rc4117136875@nixpkgs.nixlore.dev>
In-Reply-To: <510073.patch.06feda856c19@nixpkgs.nixlore.dev>
References: <510073@nixpkgs.nixlore.dev> <510073.patch.06feda856c19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510073#discussion_r4117136875
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildstream-plugins/default.nix b/pkgs/development/python-modules/buildstream-plugins/default.nix
> @@ -24,9 +30,73 @@ buildPythonPackage rec {
> [...]
> +    "workspace.py::test_open"
> +  ];
> +
> +  # /dev/fuse is not available inside the Nix build sandbox, so buildbox-casd's
> +  # default FUSE-based staging strategy cannot work here. Force the hardlink/copy
> +  # stager instead, same as `buildstream` itself.
> +  preCheck = ''
> +    export BUILDBOX_STAGER=copy-or-link

If you rewrite the test as a NixOS VM test, you can have access to /dev/fuse
