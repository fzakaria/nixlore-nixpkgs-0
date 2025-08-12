From: "Bang Lee" <qusicx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] slock: move config logic inside and allow more options
Date: Tue, 12 Aug 2025 02:49:09 +0000
Message-ID: <432977.patch.3d98b57f6576@nixpkgs.nixlore.dev>
In-Reply-To: <432977@nixpkgs.nixlore.dev>
References: <432977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432977/commits/3d98b57f6576953db686071c54d7213545bc8bb8
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/screensavers/slock/default.nix | 12 ++++++++----
 pkgs/top-level/all-packages.nix          |  4 +---
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/misc/screensavers/slock/default.nix b/pkgs/misc/screensavers/slock/default.nix
index 235b9fac71a6..a8fbfe8f7b90 100644
--- a/pkgs/misc/screensavers/slock/default.nix
+++ b/pkgs/misc/screensavers/slock/default.nix
@@ -8,9 +8,10 @@
   libXext,
   libXrandr,
   libxcrypt,
-  # default header can be obtained from
-  # https://git.suckless.org/slock/tree/config.def.h
-  conf ? null,
+  config,
+  conf ? config.slock.conf or null,
+  patches ? config.slock.patches or [ ],
+  extraLibs ? config.slock.extraLibs or [ ],
   # update script dependencies
   gitUpdater,
 }:
@@ -30,7 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
     libXext
     libXrandr
     libxcrypt
-  ];
+  ]
+  ++ extraLibs;
 
   installFlags = [ "PREFIX=$(out)" ];
 
@@ -40,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp ${writeText "config.def.h" conf} config.def.h
   '';
 
+  inherit patches;
+
   makeFlags = [ "CC:=$(CC)" ];
 
   passthru.updateScript = gitUpdater {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a7a5c9e0ecf..728233ea334d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15900,9 +15900,7 @@ with pkgs;
 
   sane-frontends = callPackage ../applications/graphics/sane/frontends.nix { };
 
-  slock = callPackage ../misc/screensavers/slock {
-    conf = config.slock.conf or null;
-  };
+  slock = callPackage ../misc/screensavers/slock { };
 
   snscrape = with python3Packages; toPythonApplication snscrape;
 
