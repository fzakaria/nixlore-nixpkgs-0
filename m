From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Tue, 19 May 2026 18:55:03 +0000
Message-ID: <521460.rc3268831428@nixpkgs.nixlore.dev>
In-Reply-To: <521460@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r3268831428
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  fetchurl,
> +  pname ? "greenlight",
> +  version ? "2.4.1",
> +  src-appimage ? fetchurl {
> +    url = "https://github.com/unknownskl/greenlight/releases/download/v${version}/Greenlight-${version}.AppImage";
> +    hash = "sha256-CYf0BCkQB4ms9bj9fPgEgdjHA/JvKaCxgC6wb7/bc1c=";
> +  },
> +}:

Most appimage based packages don't take src/version/pname via derivation arguments. Please don't do this unless there is a specific need to, especially `pname` should not be specified here.

Please stick to the existing patterns from the documentation in `doc/build-helpers/images/appimagetools.section.md` and specify them in your `let ... in` section, see for example `pkgs/by-name/be/betterdiscord-installer/package.nix` for a package that mostly does the same steps (extract + wrapType2) as you.
