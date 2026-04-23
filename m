From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qalculate-gtk: fixing mac integration
Date: Thu, 23 Apr 2026 16:27:42 +0000
Message-ID: <512556.rc3132265841@nixpkgs.nixlore.dev>
In-Reply-To: <512556.patch.efcf03df083f@nixpkgs.nixlore.dev>
References: <512556@nixpkgs.nixlore.dev> <512556.patch.efcf03df083f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512556#discussion_r3132265841
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qa/qalculate-gtk/package.nix b/pkgs/by-name/qa/qalculate-gtk/package.nix
> @@ -16,29 +17,42 @@
> [...]
> +    substituteInPlace configure.ac \
> +      --replace-fail 'AM_CONDITIONAL(PLATFORM_MACOS, test "$build_macos" = "yes")' \
> +                     'AM_CONDITIONAL(PLATFORM_MACOS, test "$build_mac" = "yes")'
> +
> +    substituteInPlace src/Makefile.am \
> +      --replace-fail '$(GTK_MAC_CFLAGS)' '@GTK_MAC_CFLAGS@' \
> +      --replace-fail '$(GTK_MAC_LIBS)' '@GTK_MAC_LIBS@'
> +  '';

Could you maybe merge an upstream patch to fix this? Then it will be trivial that the patch can be removed on the next release.
