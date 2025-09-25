From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Thu, 25 Sep 2025 03:19:28 +0000
Message-ID: <445583.rc2377581518@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2377320312@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2377320312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2377581518
X-GitHub-Login: magnetophon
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

OK, thanks.
I noticed in ``all-packages.nix``, the other programs that have both an x11 and a wayland version, treat the x11 version as the default, without a special name, for example:
```nix
  rofi-pass = callPackage ../tools/security/pass/rofi-pass.nix { };
  rofi-pass-wayland = callPackage ../tools/security/pass/rofi-pass.nix {
    backend = "wayland";
  };
```
The ones that are defined in ``../by-name/`` leave out the x11 version in ``all-packages.nix``.
I've adopted those conventions.
