From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: make it easier to override builtin plugins
Date: Sun, 18 Jan 2026 11:33:22 +0000
Message-ID: <471166.rc2702340348@nixpkgs.nixlore.dev>
In-Reply-To: <471166.patch.fb900e526ede@nixpkgs.nixlore.dev>
References: <471166@nixpkgs.nixlore.dev> <471166.patch.fb900e526ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471166#discussion_r2702340348
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -485,6 +485,25 @@ buildPythonPackage {
> [...]
> +              (prev: {
> +                postPatch = (prev.postPatch or "") + ''
> +                  mkdir -p beetsplug/my_special_plugin
> +                  touch beetsplug/my_special_plugin/__init__.py
> +                '';
> +              });
> +        in
> +        beets-with-new-builtin-plugin;

I see now how you fixed it! Pretty delicate indeed :).
