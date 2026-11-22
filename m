From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Sun, 22 Nov 2026 00:41:10 +0000
Message-ID: <496059.rc4655796492@nixpkgs.nixlore.dev>
In-Reply-To: <496059.patch.5863c98be03e@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev> <496059.patch.5863c98be03e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#discussion_r4655796492
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lanzaboote-tool/package.nix b/pkgs/by-name/la/lanzaboote-tool/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  rustPlatform,
> +  sbsigntool,
> +  stdenv,
> +  systemd,
> +}:
> +
> +let
> +  stub = pkgsCross."${stdenv.hostPlatform.qemuArch}-unknown-uefi".lanzaboote-uefi-stub;

Take this as a parameter of this function and make it `{ stub ? pkgsCross."..." }` so that it can be overridden.
