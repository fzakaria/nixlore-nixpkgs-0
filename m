From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cmdliner: 1.1.0 -> 2.1.0
Date: Wed, 28 Jan 2026 08:08:32 +0000
Message-ID: <484414.rc2735361013@nixpkgs.nixlore.dev>
In-Reply-To: <484414.patch.747ef1389111@nixpkgs.nixlore.dev>
References: <484414@nixpkgs.nixlore.dev> <484414.patch.747ef1389111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484414#discussion_r2735361013
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cmdliner/default.nix b/pkgs/development/ocaml-modules/cmdliner/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  stdenv,
> +  fetchurl,
> +  ocaml,
> +  version ?
> +    # The 2.1.0 release is compatible with OCaml >= 4.08. To avoid breaking packages, the requirement is set to the latest release.
> +    # In general, it's better to specify versions explicitly to avoid breaking packages, ie. use ocamlPackages.cmdliner_X_X.
> +    if lib.versionAtLeast ocaml.version "5.4.0" then
> +      "2.1.0"

This is too optimistic to set version 2 as the default, given that you are not planning to address the resulting fall-out.
