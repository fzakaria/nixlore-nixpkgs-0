From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Sun, 04 Oct 2026 14:13:29 +0000
Message-ID: <513484.rc4178016436@nixpkgs.nixlore.dev>
In-Reply-To: <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r4178016436
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -212,6 +224,7 @@ stdenv.mkDerivation (finalAttrs: {
>      gjs
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    libxcursor

Looks like this is a dependency on Linux too: https://gitlab.gnome.org/GNOME/gimp/-/blob/67cefc7ac309474c1c95cad2ee26dc67cacdbddb/meson.build#L1087

Apparently, we did not notice it is underspecified because it is propagated by `gtk3` on Linux. Could you please move adding it into a separate commit since it is not Darwin specific?
