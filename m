From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Thu, 18 Sep 2025 11:52:40 +0000
Message-ID: <443747.rc2358828037@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc2356385683@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc2356385683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r2358828037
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

Slightly improved, but we don't create the parent directories before installing, as `make install` expects them to exist.

```
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install flags: SHELL=/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash DESTDIR=/nix/store/
...
/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin/install -m 644 init/org.gophernicus.server.plist /nix/store/ipmcp5lgdzs2g4d5dz3nh117dq94ag6r-gophernicus-3.1.1/Library/LaunchDaemons
install: cannot create regular file '/nix/store/ipmcp5lgdzs2g4d5dz3nh117dq94ag6r-gophernicus-3.1.1/Library/LaunchDaemons': No such file or directory
make: *** [Makefile:160: install-osx] Error 1
```

This is fixed with
```diff
diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
index 252073055a79..4d3dc35b0c5a 100644
--- a/pkgs/by-name/go/gophernicus/package.nix
+++ b/pkgs/by-name/go/gophernicus/package.nix
@@ -42,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     "DESTDIR=${placeholder "out"}"
   ];

+  preInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Library/LaunchDaemons"
+  '';
+
   installTargets = [
     "install"
   ]
 ```

With this fix, we still break on the install script trying to chown [here](https://github.com/gophernicus/gophernicus/blob/master/Makefile.in#L161), which is not allowed:
```
...
/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin/install -m 644 init/org.gophernicus.server.plist /nix/store/n5404gj5kqb5v1j0alfv2kpvq4gclnrr-gophernicus-3.1.1/Library/LaunchDaemons
chown -h root:admin /nix/store/n5404gj5kqb5v1j0alfv2kpvq4gclnrr-gophernicus-3.1.1/share/gophernicus/gopher /nix/store/n5404gj5kqb5v1j0alfv2kpvq4gclnrr-gophernicus-3.1.1/share/gophernicus/gopher/*
chown: changing ownership of '/nix/store/n5404gj5kqb5v1j0alfv2kpvq4gclnrr-gophernicus-3.1.1/share/gophernicus/gopher': Operation not permitted
chown: changing ownership of '/nix/store/n5404gj5kqb5v1j0alfv2kpvq4gclnrr-gophernicus-3.1.1/share/gophernicus/gopher/gophermap': Operation not permitted
make: *** [Makefile:161: install-osx] Error 1
```

Maybe patch install-osx to be nix-friendly and non-chownig? I can try to create this patch if you want.
