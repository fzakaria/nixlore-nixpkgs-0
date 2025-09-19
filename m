From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qt6.qtdoc: clean up
Date: Fri, 19 Sep 2025 04:57:54 +0000
Message-ID: <444219.patch.bcc0e0837182@nixpkgs.nixlore.dev>
In-Reply-To: <444219@nixpkgs.nixlore.dev>
References: <444219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444219/commits/bcc0e083718215beecebb50df8ab8c36040b5b46
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtdoc.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdoc.nix b/pkgs/development/libraries/qt-6/modules/qtdoc.nix
index fa091d4c6da6..5e35b4b5d5fb 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdoc.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdoc.nix
@@ -16,12 +16,7 @@ qtModule {
   '';
   nativeBuildInputs = [ (qttools.override { withClang = true; }) ];
   propagatedBuildInputs = [ qtdeclarative ];
-  cmakeFlags = [
-    "-DCMAKE_MESSAGE_LOG_LEVEL=STATUS"
-  ];
-  dontUseNinjaBuild = true;
-  buildFlags = [ "docs" ];
-  dontUseNinjaInstall = true;
-  installFlags = [ "install_docs" ];
-  outputs = [ "out" ];
+
+  ninjaFlags = [ "docs" ];
+  installTargets = [ "install_docs" ];
 }
