From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Tue, 05 May 2026 06:18:57 +0000
Message-ID: <443747.rc3186399582@nixpkgs.nixlore.dev>
In-Reply-To: <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3186399582
X-GitHub-Login: Feyorsh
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

```suggestion

    sed -e '/etc\/xinetd.d/d' \
        -e '/$(DESTDIR)$(ROOT)/d' \
        -e 's,-T init/$(NAME).xinetd.*,-D init/$(NAME).xinetd $(DESTDIR)$(out)$(XINETD)/$(NAME).xinetd,' \
        -e 's,$(INSTALL) -s,$(INSTALL) -s --strip-program=${stdenv.cc.targetPrefix}strip,' \
        -i Makefile.in
```
