From: "SUPERCILEX" <SUPERCILEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 24 Sep 2025 23:59:35 +0000
Message-ID: <445583.rc2377320312@nixpkgs.nixlore.dev>
In-Reply-To: <445583.patch.07850aa99344@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.patch.07850aa99344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2377320312
X-GitHub-Login: SUPERCILEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    echo "Building package: clipboard-history-wayland"
> +    cargo build $flagsArray --package clipboard-history-wayland --no-default-features
> +    echo "Building package: clipboard-history"
> +    cargo build $flagsArray --package clipboard-history
> +    echo "Building package: clipboard-history-tui"
> +    cargo build $flagsArray --package clipboard-history-tui
> +    echo "Building package: clipboard-history-egui"
> +    cargo build $flagsArray --package clipboard-history-egui

This should have ` --no-default-features --features $XDG_SESSION_TYPE`. But maybe you can't do that in nix? The persistent background window only works with `--no-default-features --features x11`, so you need to pass in x11 or wayland depending on what you're running on.

Also it's a little sad that everybody needs to install both wayland and x11 deps. So how hard would it be to split this up into two packages? One for x11 people and one for wayland people.
