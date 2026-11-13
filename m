From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.panel: 1.9.4 -> 1.10.0; adopt
Date: Fri, 13 Nov 2026 16:06:16 +0000
Message-ID: <587368.rc4565665435@nixpkgs.nixlore.dev>
In-Reply-To: <587368.rc4565248342@nixpkgs.nixlore.dev>
References: <587368@nixpkgs.nixlore.dev> <587368.rc4565248342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587368#discussion_r4565665435
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panel-material-ui/default.nix b/pkgs/development/python-modules/panel-material-ui/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  src = fetchPypi {
> +    pname = "panel_material_ui";
> +    inherit (finalAttrs) version;
> +    hash = "sha256-LrP7If6+EXP3K9fbU32IiikUBvpZ558zUZNy7EFdqZU=";
> +  };
> +
> +  # The sdist already ships the compiled JS bundle; compiling it would
> +  # require node and panel, which depends on this package

the ideal solution sometime the next decade would be to split python builds into two derivations/stages: building the wheel, then install and test the wheel. That would solve most circular dependency issues
