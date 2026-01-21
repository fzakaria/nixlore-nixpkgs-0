From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to `pkgs/by-name`
Date: Wed, 21 Jan 2026 08:08:05 +0000
Message-ID: <480855.rc2711412849@nixpkgs.nixlore.dev>
In-Reply-To: <480855.patch.841991c642f2@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev> <480855.patch.841991c642f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855#discussion_r2711412849
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcryptui/package.nix b/pkgs/by-name/li/libcryptui/package.nix
> @@ -10,13 +10,16 @@
> [...]
>    gnupg,
>    gpgme,
>    dbus-glib,
>    gcr,
>  }:
> -
> +let
> +  gtk3' = if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3;

Can you also move this to the top like the other `gtk3' ?`?
