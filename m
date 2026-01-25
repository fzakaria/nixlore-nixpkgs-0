From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: add plasmaSupport option
Date: Sun, 25 Jan 2026 17:31:02 +0000
Message-ID: <483541.rc2725755399@nixpkgs.nixlore.dev>
In-Reply-To: <483541.patch.dd8978e6e3c8@nixpkgs.nixlore.dev>
References: <483541@nixpkgs.nixlore.dev> <483541.patch.dd8978e6e3c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483541#discussion_r2725755399
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -94,8 +94,10 @@
>    addDriverRunpath,
>    undmg,
>  
> -  # For QT support
> +  # Enables Chrome's "Use QT" appearance to introspect the user's Plasma theme
> +  plasmaSupport ? false,
>    qt6,
> +  kdePackages ? { },

Why the "`? { }`"?

Might I suggest (if it works/matches your intention): `kdePackages ? null,`, then `assert plasmaSupport -> (kdePackages != null);`.
