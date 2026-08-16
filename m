From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spice-gtk: 0.42 -> 0.43; split into spice-glib and spice-gtk
Date: Sun, 16 Aug 2026 14:54:31 +0000
Message-ID: <550821.rc3792026231@nixpkgs.nixlore.dev>
In-Reply-To: <550821.patch.a3932d01b65e@nixpkgs.nixlore.dev>
References: <550821@nixpkgs.nixlore.dev> <550821.patch.a3932d01b65e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550821#discussion_r3792026231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spice-glib/package.nix b/pkgs/by-name/sp/spice-glib/package.nix
> @@ -185,21 +200,38 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    let
> +      descriptions =
> +        if withGtk then
> +          {
> +            description = "SPICE Glib client library with GTK+3 widgets";
> +            longDescription = ''
> +              spice-glib provides support for Glib apps to interact with the SPICE
> +              protocol and spice-gtk itself provides a GTK 3 SPICE widget.

Since we only change two lines here and a suffix in the short description, we can also do an inline condition.
