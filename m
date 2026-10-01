From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kanidm: cleanup versions before 1.10 and improve release process
Date: Thu, 01 Oct 2026 20:56:08 +0000
Message-ID: <569150.rc4160396745@nixpkgs.nixlore.dev>
In-Reply-To: <569150.rc4160096300@nixpkgs.nixlore.dev>
References: <569150@nixpkgs.nixlore.dev> <569150.rc4160096300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569150#discussion_r4160396745
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/generic.nix b/pkgs/servers/kanidm/generic.nix
> @@ -76,38 +67,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      in
>      ''
>        cp ${format profile} libs/profiles/${finalAttrs.env.KANIDM_BUILD_PROFILE}.toml
>        substituteInPlace libs/profiles/${finalAttrs.env.KANIDM_BUILD_PROFILE}.toml --replace-fail '@htmx_ui_pkg_path@' "$out/ui/hpkg"
> -    ''
> -    + lib.optionalString (rustVersion != null) ''
> -      substituteInPlace Cargo.toml \
> -        --replace-fail 'rust-version = "${rustVersion.from}"' 'rust-version = "${rustVersion.to}"'

I'd say if/when we need this again we can add the substitution back. They don't seem to be bumping it as frequently any longer though, given that it still has 1.96.
