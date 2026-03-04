From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] qt5.qtModule: avoid relying on env variables, enable __structuredAttrs
Date: Wed, 04 Mar 2026 16:43:29 +0000
Message-ID: <496613.patch.28eae7c50b7a@nixpkgs.nixlore.dev>
In-Reply-To: <496613@nixpkgs.nixlore.dev>
References: <496613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496613/commits/28eae7c50b7a59f417f85c7e3dba21770b6c2bfb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/qtModule.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index 04daeb222aef..d37e11aa9efe 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -97,11 +97,14 @@ mkDerivation (
           done
       fi
 
+      ${lib.optionalString (lib.hasAttr "devTools" args) ''devTools="${lib.concatStringsSep " " args.devTools}"''}
       moveQtDevTools
 
       ${args.postFixup or ""}
     '';
 
+    __structuredAttrs = true;
+
     meta = {
       homepage = "https://www.qt.io";
       description = "Cross-platform application framework for C++";
