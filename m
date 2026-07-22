From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Wed, 22 Jul 2026 18:54:34 +0000
Message-ID: <443747.rc3632971162@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc3186399582@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc3186399582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3632971162
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace README.md \
> +      --replace-warn 'DEVEL' '${finalAttrs.version}'
> +
> +    substituteInPlace src/gophernicus.h \
> +      --replace-fail 'SAFE_PATH    "/usr/bin:/bin"' 'SAFE_PATH    "/usr/bin:/bin:/run/gophernicus/bin"'
> +

I don't entirely get the rationale between the xinetd patches and `$(DESTDIR)$(ROOT)` removal.

The xinetd config file seems to render correctly to `$out/etc/xinetd/gophernicus` without these deletions, am I missing something?

Is the intention behind the `$(DESTDIR)$(ROOT)` removal to get rid of the chown/chmod statements in `install-osx`? If so, I think the existing sed statement should already fix it.
