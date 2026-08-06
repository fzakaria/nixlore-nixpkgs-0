From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokyonight-gtk-theme: init at 2025.10.23
Date: Thu, 06 Aug 2026 13:51:23 +0000
Message-ID: <549881.rc3729339407@nixpkgs.nixlore.dev>
In-Reply-To: <549881.patch.f408be23b2fe@nixpkgs.nixlore.dev>
References: <549881@nixpkgs.nixlore.dev> <549881.patch.f408be23b2fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549881#discussion_r3729339407
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokyonight-gtk-theme/package.nix b/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +      description = "GTK theme based on the Tokyo Night colour palette";
> +      homepage = "https://github.com/Fausto-Korpsvart/Tokyonight-GTK-Theme";
> +      license = lib.licenses.gpl3Plus;
> +      maintainers = with lib.maintainers; [
> +        garaiza-93
> +        d3vil0p3r
> +      ];
> +      platforms = lib.platforms.unix;

`meta.platforms` is set to `lib.platforms.unix`, but this derivation depends on `gnome-shell` (Linux-only), so advertising/supporting non-Linux Unix platforms (e.g. Darwin) is misleading and can cause CI/build selection issues. Restrict the platforms to Linux to match the dependency set.
