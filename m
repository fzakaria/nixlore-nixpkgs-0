From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/36] tclPackages.dbus: use finalAttrs
Date: Mon, 10 Aug 2026 13:22:43 +0000
Message-ID: <551143.patch.7d610f19f91b@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/7d610f19f91b2c3a3c38c25e06573e10aa3004e4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/dbus/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tcl-modules/dbus/default.nix b/pkgs/development/tcl-modules/dbus/default.nix
index a881931b1d6c..5de67a8edefa 100644
--- a/pkgs/development/tcl-modules/dbus/default.nix
+++ b/pkgs/development/tcl-modules/dbus/default.nix
@@ -6,12 +6,12 @@
   dbus,
 }:
 
-mkTclDerivation rec {
+mkTclDerivation (finalAttrs: {
   pname = "dbus";
   version = "4.1";
 
   src = fetchzip {
-    url = "https://chiselapp.com/user/schelte/repository/dbus/uv/dbus-${version}.tar.gz";
+    url = "https://chiselapp.com/user/schelte/repository/dbus/uv/dbus-${finalAttrs.version}.tar.gz";
     hash = "sha256-8VIw475Q9kRh6UV6FxWCXKLKasqM1z58ed0rMgzEX3I=";
   };
 
@@ -29,4 +29,4 @@ mkTclDerivation rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fgaz ];
   };
-}
+})
