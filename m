From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinact: sync go patch version
Date: Wed, 11 Feb 2026 19:05:36 +0000
Message-ID: <472064.rc2794974190@nixpkgs.nixlore.dev>
In-Reply-To: <472064.patch.6c3d094fd1b3@nixpkgs.nixlore.dev>
References: <472064@nixpkgs.nixlore.dev> <472064.patch.6c3d094fd1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472064#discussion_r2794974190
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
> @@ -24,6 +25,16 @@ buildGoModule (finalAttrs: {
>  
>    vendorHash = "sha256-EqfhHy9OUiaoCI/VFjUJlm917un3Lf4/cUmeHG7w9Bg=";
>  
> +  # Upstream updates the Go version quickly. In nixpkgs, these updates remain in the staging branch for a while before reaching master.
> +  # This adjusts go.mod to match the version available in nixpkgs, but only if they share the same major/minor version.

In this case, should we use `buildGoLatestModule`?

https://github.com/NixOS/nixpkgs/blob/948ef70f04c4bea6cb3e66d9b93170267bb6fffc/pkgs/build-support/go/README.md?plain=1#L21-L24
