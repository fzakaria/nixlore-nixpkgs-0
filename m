From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Thu, 25 Sep 2025 05:26:14 +0000
Message-ID: <445583.rc2377770695@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2377320312@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2377320312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2377770695
X-GitHub-Login: h7x4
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

Even though the packages now only contains either wayland or x11 binaries, the module wouldn't know which one to use.

Maybe it's good enough to add an `mkPackageOption` so the user can change which package they want to use themselves? Alternatively, we could make the default of the package option check if wayland is enabled in `config`, and choose a package based on that.

I don't think we need a separate service for each variant.

I'm on mobile atm, will write a diff later. Ping me if I've been silent for a day, then I've likely just forgot :)

Edit: I see there's already a package option, that's half of the work done at least
