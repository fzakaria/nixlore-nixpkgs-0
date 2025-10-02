From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-desktop: restored darwin support
Date: Thu, 02 Oct 2025 17:24:21 +0000
Message-ID: <448039.rc2399550895@nixpkgs.nixlore.dev>
In-Reply-To: <448039.patch.b790574dd424@nixpkgs.nixlore.dev>
References: <448039@nixpkgs.nixlore.dev> <448039.patch.b790574dd424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448039#discussion_r2399550895
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
> @@ -6,32 +6,50 @@
> [...]
> +        hash = linuxHash;
> +      };
> +      "aarch64-darwin" = fetchurl {
> +        url = "https://proton.me/download/mail/macos/${version}/ProtonMail-desktop.dmg";
> +        hash = darwinHash;
> +      };
> +      "x86_64-darwin" = fetchurl {
> +        url = "https://proton.me/download/mail/macos/${version}/ProtonMail-desktop.dmg";

Note: although the official Darwin URL does not have a version in it, I've tested this and it seems to be working (tested with "1.9.1" and "1.9.0")
