From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 24 Sep 2025 13:39:48 +0000
Message-ID: <445583.rc2375844008@nixpkgs.nixlore.dev>
In-Reply-To: <445583.patch.07850aa99344@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.patch.07850aa99344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2375844008
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    echo "Building package: clipboard-history"
> +    cargo build $flagsArray --package clipboard-history
> +    echo "Building package: clipboard-history-tui"
> +    cargo build $flagsArray --package clipboard-history-tui
> +    echo "Building package: clipboard-history-egui"
> +    cargo build $flagsArray --package clipboard-history-egui
> +
> +     runHook postBuild

nit:

```suggestion
    runHook preBuild

    local flagsArray=("-j $NIX_BUILD_CORES --target x86_64-unknown-linux-gnu --offline --release");
    concatTo flagsArray cargoBuildFlags;

    echo "Building package: clipboard-history-server"
    cargo build $flagsArray --package clipboard-history-server --no-default-features --features systemd
    echo "Building package: clipboard-history-x11"
    cargo build $flagsArray --package clipboard-history-x11 --no-default-features
    echo "Building package: clipboard-history-wayland"
    cargo build $flagsArray --package clipboard-history-wayland --no-default-features
    echo "Building package: clipboard-history"
    cargo build $flagsArray --package clipboard-history
    echo "Building package: clipboard-history-tui"
    cargo build $flagsArray --package clipboard-history-tui
    echo "Building package: clipboard-history-egui"
    cargo build $flagsArray --package clipboard-history-egui

    runHook postBuild
```
