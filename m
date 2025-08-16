From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicle-desktop: init at unstable-2025-08-15
Date: Sat, 16 Aug 2025 13:47:09 +0000
Message-ID: <434069.rc2280438970@nixpkgs.nixlore.dev>
In-Reply-To: <434069.patch.eddddd63c9da@nixpkgs.nixlore.dev>
References: <434069@nixpkgs.nixlore.dev> <434069.patch.eddddd63c9da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434069#discussion_r2280438970
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +let
> +  twemoji-assets = pkgs.fetchFromGitHub {
> +    owner = "twitter";
> +    repo = "twemoji";
> +    rev = "v14.0.2";
> +    hash = "sha256-YoOnZ5uVukzi/6bLi22Y8U5TpplPzB7ji42l+/ys5xI=";
> +  };
> +in

```suggestion
{
  fetchFromGitHub,
  cargo-tauri,
  fetchgit,
  git,
  glib,
  gtk3,
  importNpmLock,
  lib,
  libsoup_3,
  nodejs,
  openssh,
  openssl,
  pkg-config,
  playwright-driver,
  radicle-node,
  rustPlatform,
  webkitgtk_4_1,
  wrapGAppsHook4,
}:

let
  twemoji-assets = fetchFromGitHub {
    owner = "twitter";
    repo = "twemoji";
    tag = "v14.0.2";
    hash = "sha256-YoOnZ5uVukzi/6bLi22Y8U5TpplPzB7ji42l+/ys5xI=";
  };
in
```
