From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Wed, 17 Sep 2025 22:06:14 +0000
Message-ID: <443747.rc2356888453@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc2356385683@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc2356385683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r2356888453
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +    substituteInPlace src/gophernicus.h \
> +      --replace-fail 'SAFE_PATH    "/usr/bin:/bin"' 'SAFE_PATH    "/usr/bin:/bin:/run/gophernicus/bin"'
> +  '';
> +
> +  configureFlags = [
> +    "--gopherroot=${placeholder "out"}/share/gophernicus/gopher"
> +    "--systemd=${placeholder "out"}/lib/systemd/system"

It builds as in buildPhase, but fails on install.

```
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install flags: SHELL=/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash install
/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin/install -d -m 755 //nix/store/f8nigipi2fmdpy9jvhd3lk982ps3v7cy-gophernicus-3.1.1/share/man/man8
/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin/install -m 644 -t //nix/store/f8nigipi2fmdpy9jvhd3lk982ps3v7cy-gophernicus-3.1.1/share/man/man8 gophernicus.8
/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin/install -d -m 755 //nix/store/f8nigipi2fmdpy9jvhd3lk982ps3v7cy-gophernicus-3.1.1/share/gophernicus/gopher
/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin/install -m 644 gophermap.sample //nix/store/f8nigipi2fmdpy9jvhd3lk982ps3v7cy-gophernicus-3.1.1/share/gophernicus/gopher/gophermap
/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin/install -m 644 init/org.gophernicus.server.plist //Library/LaunchDaemons
install: cannot create regular file '//Library/LaunchDaemons/org.gophernicus.server.plist': Permission denied
make: *** [Makefile:160: install-osx] Error 1
```

https://github.com/gophernicus/gophernicus/blob/master/Makefile.in#L159-L162 installs relative to "DESTDIR", which we should be able to change (https://github.com/gophernicus/gophernicus/blob/master/Makefile.in#L14) to install into $out.

`nix-locate -r "Library/Launch.*\.plist" | cut -d"." -f1 | sort | uniq | wc -l  ` shows that only 8 packages include any Launch{Agents|Daemons}/*.plist files anyways, so it is probably not uncommon to skip this step and only install the binary if you prefer.
