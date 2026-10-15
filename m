From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Thu, 15 Oct 2026 03:13:41 +0000
Message-ID: <573955.rc4278633480@nixpkgs.nixlore.dev>
In-Reply-To: <573955.patch.275edd7c71a6@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev> <573955.patch.275edd7c71a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#discussion_r4278633480
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix
> @@ -13,18 +13,20 @@
> [...]
>    glib,
> -  gtk2-x11,
> -  gtkglext,
> +  gtk2-x11, # to be retired with <= 0.101
> +  gtkglext, # to be retired with <= 0.101
>    libGL,
>    libGLU,
> +  gtk4,

> A new GTK4 UI backend, now the default on 64-bit Linux; 32-bit Linux [continues to use GTK3](https://re.factorcode.org/2025/12/migrating-to-gtk3.html), which remains a build option on other supported Linux architectures.

> 64-bit Linux builds now select GTK4 by default; use -ui-backend=gtk3 when bootstrapping if GTK3 is required. 32-bit Linux uses GTK3 and does not support GTK4.

Seems like we could offer gtk3 as a option for all, but would be required to get it working with the listener for 32-bit.
