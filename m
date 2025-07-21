From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkwebfont: init at 0.2.0-alpha10
Date: Mon, 21 Jul 2025 06:23:15 +0000
Message-ID: <427063.rc2218300202@nixpkgs.nixlore.dev>
In-Reply-To: <427063.patch.5b33b54dbb88@nixpkgs.nixlore.dev>
References: <427063@nixpkgs.nixlore.dev> <427063.patch.5b33b54dbb88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427063#discussion_r2218300202
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkwebfont/package.nix b/pkgs/by-name/mk/mkwebfont/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  mkwebfont,
> +  rustPlatform,
> +  testers,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
More preferred over rec whenever possible. Also moves the recursion from `callPackage` to the builder
