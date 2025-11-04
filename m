From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cdemu: migrate to by-name and refactor definitions
Date: Tue, 04 Nov 2025 17:50:49 +0000
Message-ID: <458540.rc2491548252@nixpkgs.nixlore.dev>
In-Reply-To: <458540.patch.a156cab325be@nixpkgs.nixlore.dev>
References: <458540@nixpkgs.nixlore.dev> <458540.patch.a156cab325be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458540#discussion_r2491548252
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcdemu/package.nix b/pkgs/by-name/gc/gcdemu/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +  buildInputs = [
> +    libnotify
> +    adwaita-icon-theme
> +    gdk-pixbuf
> +    libappindicator-gtk3
> +  ];
> +  dependencies = with python3Packages; [ pygobject3 ];

The attribute name `dependencies` should be `propagatedBuildInputs` for Python applications built with `buildPythonApplication`. The `dependencies` attribute is used in the new PEP 517 Python packaging, but this package uses `pyproject = false`, indicating it's not using PEP 517 packaging.
```suggestion
  propagatedBuildInputs = with python3Packages; [ pygobject3 ];
```
