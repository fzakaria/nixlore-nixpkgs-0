From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix clang builds
Date: Mon, 20 Oct 2025 00:26:25 +0000
Message-ID: <449689.c3420110292@nixpkgs.nixlore.dev>
In-Reply-To: <449689@nixpkgs.nixlore.dev>
References: <449689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449689#issuecomment-3420110292
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matteo-pacini @jtojnar  Now that this has been merged into master I have try building the package however still get these build errors when building on aarch64-darwin. Maybe a new issue should be opened or this PR should be revised. I do not know how the upstream changes to gtk3 might affect this as well:
```console
../tests/gtkgears.c:309:5: error: call to undeclared library function 'sincos' with type 'void (double, double *, double *)'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  309 |     sincos(i * 2.0 * G_PI / teeth + da * 0, &s[0], &c[0]);
      |     ^
../tests/gtkgears.c:309:5: note: include the header <math.h> or explicitly provide a declaration for 'sincos'
1 error generated.
```
Right now without this package firefox cannot be installed on aarch64-darwin. I get this when running `nix build github:nixos/nixpkgs#gtk3-x11` as well when trying when installing Firefox (I know this is not necessary to do it in this way just trying to be extra explicit):
```nix
(pkgsMaster.wrapFirefox.override {
  libcanberra-gtk3 = pkgsMaster.libcanberra-gtk3.override { gtk3-x11 = pkgsMaster.gtk3-x11; };
})
  pkgsMaster.firefox-bin-unwrapped
  { };
```
Here is the GitHub on the Firefox build issue related to gtk3-x11 on #451884. I also do not know why the firefox wrapper require this package on darwin system. Looking at the package file it seems there are a lot of checks related to darwin and if the gtk_modules should be installed however there is one line that does not have this check and I think that is why it is still required to be built for darwin, but I do not know the firefox wrapper that well:
https://github.com/NixOS/nixpkgs/blob/544961dfcce86422ba200ed9a0b00dd4b1486ec5/pkgs/applications/networking/browsers/firefox/wrapper.nix#L557
