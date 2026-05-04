From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prefab-ui: init at 0.19.1
Date: Mon, 04 May 2026 07:00:39 +0000
Message-ID: <510123.rc3179842601@nixpkgs.nixlore.dev>
In-Reply-To: <510123.patch.8d8cdf8cfe09@nixpkgs.nixlore.dev>
References: <510123@nixpkgs.nixlore.dev> <510123.patch.8d8cdf8cfe09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510123#discussion_r3179842601
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefab-ui/default.nix b/pkgs/development/python-modules/prefab-ui/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  postPatch = ''
> +    # Remove the `dev` command; this command is _not_ user-facing
> +    # and fails entirely in nix because it needs several
> +    # undocumented dependencies (npx, uv, etc) and tries to
> +    # generate files in the repository root, i.e. the Nix store.
> +    sed -i '/app.command(dev_app)/d' src/prefab_ui/cli/cli.py
> +  '';

```suggestion
  # Remove the `dev` command; this command is _not_ user-facing
  # and fails entirely in nix because it needs several
  # undocumented dependencies (npx, uv, etc) and tries to
  # generate files in the repository root, i.e. the Nix store.
  postPatch = ''
    sed -i '/app.command(dev_app)/d' src/prefab_ui/cli/cli.py
  '';
```
Nit: It's better to leave comments out of nix strings so that we can later change them without having to rebuild any packages.
