From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: allow backports of the latest Go version to the stable release
Date: Mon, 06 Oct 2025 06:04:00 +0000
Message-ID: <448881.rc2405006488@nixpkgs.nixlore.dev>
In-Reply-To: <448881.patch.9a30ebc9cb7a@nixpkgs.nixlore.dev>
References: <448881@nixpkgs.nixlore.dev> <448881.patch.9a30ebc9cb7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448881#discussion_r2405006488
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/README.md b/pkgs/build-support/go/README.md
> @@ -42,4 +42,7 @@ Based on this, we align on the following policy for toolchain/builder upgrades:
>      If the package won't build with that builder anymore, the package is marked broken.
>      It is the package maintainers responsibility to fix the package and get it working with a supported Go toolchain.
>  
> +For the stable release, we recognize that (1) removing a Go version, or updating the `go_latest` or `go` packages to a new Go minor release, would be a breaking change, and (2) some packages will need backports (e.g. for security reasons) that require the latest Go version.
> +Therefore, on the stable release, new Go versions will be backported to the `release-2x.xx` branch, but the old versions will remain, and `go`, `buildGoModule`, `go_latest`, and `buildGoLatestModule` will remain unchanged.

Could you add a sentence that rc versions shouldn't be added to the stable release branch?
