From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stirling-pdf: 1.5.0 -> 2.4.5; stirling-pdf-desktop: init at 2.4.5
Date: Wed, 11 Feb 2026 16:53:11 +0000
Message-ID: <480680.rc2794390312@nixpkgs.nixlore.dev>
In-Reply-To: <480680.rc2789311250@nixpkgs.nixlore.dev>
References: <480680@nixpkgs.nixlore.dev> <480680.rc2789311250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480680#discussion_r2794390312
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
> @@ -2,54 +2,134 @@
> [...]
> +  glib-networking,
>    jre,
> +  libsoup_3,
> +  openssl,
> +  webkitgtk_4_1,
> +
> +  isDesktopVariant, # set in all-packages.nix
> +  buildWithFrontend ? !isDesktopVariant,

`isDesktopVariant` is really a toggle. This trigger is not an extension of functionality, it switches between the server build and the desktop build.

I could have separated it into two packages, but there are too many similarities for me to do that.
