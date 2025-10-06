From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] guile: Clean up derivations, make a generic guile builder
Date: Mon, 06 Oct 2025 16:48:06 +0000
Message-ID: <447898.rc2407412805@nixpkgs.nixlore.dev>
In-Reply-To: <447898@nixpkgs.nixlore.dev>
References: <447898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447898#discussion_r2407412805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/2.2/default.nix b/pkgs/development/interpreters/guile/2.2/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    stdenv.hostPlatform != stdenv.buildPlatform
> +  ) pkgsBuildBuild.guile_2_2;
> +
> +  # XXX: See http://thread.gmane.org/gmane.comp.lib.gnulib.bugs/18903 for
> +  # why `--with-libunistring-prefix' and similar options coming from
> +  # `AC_LIB_LINKFLAGS_BODY' don't work on NixOS/x86_64.
> +  postInstall = ''
> +    sed -i "$out/lib/pkgconfig/guile"-*.pc    \

same here
