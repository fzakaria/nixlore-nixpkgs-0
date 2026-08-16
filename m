From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spice-gtk: 0.42 -> 0.43; split into spice-glib and spice-gtk
Date: Sun, 16 Aug 2026 14:53:33 +0000
Message-ID: <550821.rc3792024552@nixpkgs.nixlore.dev>
In-Reply-To: <550821.patch.a3932d01b65e@nixpkgs.nixlore.dev>
References: <550821@nixpkgs.nixlore.dev> <550821.patch.a3932d01b65e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550821#discussion_r3792024552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spice-glib/package.nix b/pkgs/by-name/sp/spice-glib/package.nix
> @@ -152,19 +170,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ]
>    ++ [
>      (lib.mesonEnable "introspection" withIntrospection)
>      (lib.mesonEnable "vapi" withIntrospection)
> +    (lib.mesonEnable "polkit" withPolkit)
> +    (lib.mesonEnable "libcap-ng" stdenv.hostPlatform.isLinux)
> +    (lib.mesonEnable "egl" stdenv.hostPlatform.isLinux)
> +    (lib.mesonEnable "gtk" withGtk)

Also move these up to the unconditional ones
