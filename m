From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Thu, 01 Oct 2026 21:16:37 +0000
Message-ID: <510072.rc4160570521@nixpkgs.nixlore.dev>
In-Reply-To: <510072.patch.5c51708c8c96@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev> <510072.patch.5c51708c8c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#discussion_r4160570521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildstream-plugins-community.nix b/nixos/tests/buildstream-plugins-community.nix
> @@ -0,0 +1,89 @@
> [...]
> +    # from `buildstream._testing._sourcetests` via `sourcetests_collection_hook`.
> +    # Their datafiles fixtures are project templates bundled inside the
> +    # already-installed (and therefore read-only, per the Nix store)
> +    # `buildstream` package; `pytest-datafiles` copies them with
> +    # `shutil.copytree`/`copy`, which preserve the source's (missing) write
> +    # bit, so code that writes into the copy (e.g. `add_plugins_conf`'s
> +    # atomic yaml dump) fails with `PermissionError`. This isn't specific to
> +    # the Nix build sandbox, so it still applies here.

Can we avoid pulling them in by setting a test path explicitly?
