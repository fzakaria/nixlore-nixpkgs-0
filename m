From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Textadept cant change Menu font size
Date: Tue, 11 Aug 2026 09:53:33 +0000
Message-ID: <551424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551424
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.42, NixOS, 26.11 (Zokor), 26.11pre1048607.b7c2ada94fe9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"musnix, nixos"`
 - nixpkgs: `/nix/store/4f27k7am4lvgbqkrjylrmdkvhfhj8s03-nixos/nixos`
GNOME Shell 50.2

I checked with upstream devs and started discussion [#717](https://github.com/orbitalquark/textadept/discussions/717) and the answer was that its the way its built on qt5 and using something like GNOME tweaks should do it.
Well after trying it doesn't!
So I modified the textadept package.nix and upgraded from qt5 to 6 and it kinda works.

Here's the changes I made:

--- /../Textadept/package.nix
+++ /../Textadept/diff
@@ -5,7 +5,7 @@
   fetchurl,
   cmake,
   withQt ? true,
`- ` libsForQt5,
`+`  qt6, qt6Packages,
   withCurses ? false,
   ncurses,
 }:
@@ -20,9 +20,9 @@
     hash = "sha256-vpBmDcnaHdpYZIfcy482G4NGor+64Dh1tzryb8JJ+c8=";
   };
 
`- ` nativeBuildInputs = [ cmake ] ++ lib.optionals withQt [ libsForQt5.wrapQtAppsHook ];
`+`  nativeBuildInputs = [ cmake ] ++ lib.optionals withQt [ qt6.wrapQtAppsHook  qt6.qt5compat];
 
`-`  buildInputs = lib.optionals withQt [ libsForQt5.qtbase ] ++ lib.optionals withCurses ncurses;
`+`  buildInputs = lib.optionals withQt [ qt6Packages.qtbase  ] ++ lib.optionals withCurses ncurses;
 
   cmakeFlags =
     lib.optional withQt [ "-DQT=ON" ]


And it works. Or at least I can see the Menu is bigger.

Part of the discussion leads me to suggest the we should have textadept builds for gtk and qt6.
Also would be nice to see the latest build for textadept, or maybe 13.1.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551424
