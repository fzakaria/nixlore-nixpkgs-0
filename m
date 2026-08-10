From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Mon, 10 Aug 2026 17:45:16 +0000
Message-ID: <443747.rc3751953910@nixpkgs.nixlore.dev>
In-Reply-To: <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3751953910
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +    substituteInPlace Makefile.in \
> +      --replace-fail \
> +        '$(INSTALL) -s' \
> +        '$(INSTALL) -s --strip-program=${stdenv.cc.targetPrefix}strip' \
> +      --replace-fail \
> +        '$(INSTALL) -m 644 init/$(PLIST) $(DESTDIR)$(LAUNCHD)' \
> +        '$(INSTALL) -Dm 644 init/$(PLIST) $(DESTDIR)$(LAUNCHD)'

```suggestion
        '$(INSTALL) -Dm 644 init/$(PLIST) $(DESTDIR)$(LAUNCHD)'
        '$(INSTALL) -Dm 644 -t $(DESTDIR)$(LAUNCHD) init/$(PLIST)'
```
This currently installs the plist to "$out/Library/LaunchDaemons", not "$out/Library/LaunchDaemons/org.gophernicus.server.plist"
