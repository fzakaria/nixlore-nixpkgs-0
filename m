From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qalculate-gtk: fixing mac integration
Date: Fri, 24 Apr 2026 10:20:47 +0000
Message-ID: <512556.rc3137043684@nixpkgs.nixlore.dev>
In-Reply-To: <512556.rc3132265841@nixpkgs.nixlore.dev>
References: <512556@nixpkgs.nixlore.dev> <512556.rc3132265841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512556#discussion_r3137043684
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

> That's what the todo comment specifies, it's recreating the merged fix that will be released in 5.11.

I understand that, and I noticed the TODO. However a patch that fails to apply is a much more common pattern to encounter in version bumps, in comparison to this. Also, it clears out the doubt whether the upstream fix has done all of what you substituted. I also think it is much easier for you to fetch a patch in comparison to writing such a substitution.
