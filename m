From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Thu, 25 Sep 2025 01:53:11 +0000
Message-ID: <445583.rc2377462049@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2377320312@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2377320312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2377462049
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

Yes. See for example https://github.com/NixOS/nixpkgs/blob/e57b3b16ad8758fd681511a078f35c416a8cc939/pkgs/tools/security/pass/rofi-pass.nix

Here they have an argument named `backend` which should be either `"x11"` or `"wayland"`, and use it further down in the package to conditionally include `buildInputs` or run stuff in the phases.

After adding this argument, you can declare named variants of the package in `pkgs/top-level/all-packages.nix`, something like

```nix
ringboard-wayland = callPackage ../by-name/ri/ringboard.nix { backend = "wayland"; };
ringboard-x11 = callPackage ../by-name/ri/ringboard.nix { backend = "x11"; };
```

Not sure if `backend` is a good name for the argument, but hopefully you get the idea.
