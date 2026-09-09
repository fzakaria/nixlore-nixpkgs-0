From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: emacsclient.desktop is broken when run with no file (ie from launcher)
Date: Wed, 09 Sep 2026 03:41:18 +0000
Message-ID: <561300.c5595431878@nixpkgs.nixlore.dev>
In-Reply-To: <561300@nixpkgs.nixlore.dev>
References: <561300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561300#issuecomment-5595431878
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still cannot reproduce.

I tried to build this with two commits mentioned in the first post and the `$out/share/applications/emacsclient.desktop` looks good.
```nix
let
  pkgs = ...; # import Nixpkgs of a specific commit
  emacsWithPackages = pkgs.emacs-pgtk.pkgs.withPackages (epkgs: [ ]);
  emacsWithoutDesktop = pkgs.runCommand "emacs-nodesktop" { } ''
    cp -rLs --no-preserve=mode ${emacsWithPackages}/ $out/;
    rm -f $out/share/applications/emacs.desktop;
    rm -f $out/share/applications/emacs-mail.desktop;
    rm -f $out/share/applications/emacsclient-mail.desktop;
  ``;
in
emacsWithoutDesktop
```
Maybe others have better luck.

A minimal reproducer, such as the above script or a NixOS test created by `pkgs.testers.runNixOSTest` ([example](https://redirect.github.com/NixOS/nixpkgs/issues/487520)) if `services.emacs` is needed to reproduce, will be very helpful.

---

BTW, after skimming through your nix config, I still do not understand why "emacs-nodesktop" is in the .desktop file.
```
< Exec=sh -c "if [ -n \\"\\$*\\" ]; then exec /nix/store/6yr4nyks2f81bp9jprimi2wd2vc4gl63-emacs-nodesktop-/bin/emacsclient --alternate-editor= --reuse-frame \\"\\$@\\"; else exec emacsclient --alternate-editor= --create-frame; fi" sh %F
```
