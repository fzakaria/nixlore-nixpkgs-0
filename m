From: "SUPERCILEX" <SUPERCILEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Thu, 25 Sep 2025 03:47:24 +0000
Message-ID: <445583.rc2377625011@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2377320312@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2377320312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2377625011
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

Sorry, can't you play the same trick as your other commit and pass in `${displayServer}` to the relevant places so a single service with the right names gets generated?
