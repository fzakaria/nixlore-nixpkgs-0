From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmeters: unstable-2025-12-15 -> 1.4.1
Date: Sat, 16 May 2026 21:26:05 +0000
Message-ID: <521029.rc3253537432@nixpkgs.nixlore.dev>
In-Reply-To: <521029.rc3253231498@nixpkgs.nixlore.dev>
References: <521029@nixpkgs.nixlore.dev> <521029.rc3253231498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521029#discussion_r3253537432
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmeters/package.nix b/pkgs/by-name/op/openmeters/package.nix
> @@ -14,28 +13,39 @@
> [...]
> +
> +  # Upstream's Cargo.toml hardcodes `default-features = false` and only
> +  # enables iced's `wayland` feature, causing winit to panic at startup
> +  # when WAYLAND_DISPLAY is unset. The README only documents bar mode as
> +  # Wayland-only; enabling `x11` lets the rest of the app run on X11
> +  # sessions as documented. Cargo.lock is updated for the resulting new
> +  # transitive dependencies.
> +  cargoPatches = [ ./enable-x11.patch ];

Upstream fixed it, can't seem to resolve due to github bug.
