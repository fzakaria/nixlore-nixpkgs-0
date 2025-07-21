From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: introduce patch to fix crashing issue
Date: Mon, 21 Jul 2025 01:56:02 +0000
Message-ID: <427003.rc2218067031@nixpkgs.nixlore.dev>
In-Reply-To: <427003.rc2218057699@nixpkgs.nixlore.dev>
References: <427003@nixpkgs.nixlore.dev> <427003.rc2218057699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427003#discussion_r2218067031
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -110,6 +110,10 @@ stdenv.mkDerivation (finalAttrs: {
>      (replaceVars ./tests-dbus-conf.patch {
>        session_conf = "${dbus.out}/share/dbus-1/session.conf";
>      })
> +
> +    # Fix a crash that occurs when trying to pick a color for text outline
> +    # TODO: remove after GIMP 3.2 is released, per https://gitlab.gnome.org/GNOME/gimp/-/issues/14047#note_2491655
> +    ./fix-text-outline-crash.patch

Yep! The patch is from https://gitlab.gnome.org/GNOME/gimp/-/commit/1685c86af5d6253151d0056a9677ba469ea10164, so I can use this as a patch
