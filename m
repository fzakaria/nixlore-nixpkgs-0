From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma5Packages.qoauth: move NIX_LDFLAGS into env for structuredAttrs
Date: Mon, 23 Mar 2026 11:37:36 +0000
Message-ID: <502550.patch.2e601f1c2285@nixpkgs.nixlore.dev>
In-Reply-To: <502550@nixpkgs.nixlore.dev>
References: <502550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502550/commits/2e601f1c2285efd8c4f2ab50704fdfe6c6e5cc1a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qoauth/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qoauth/default.nix b/pkgs/development/libraries/qoauth/default.nix
index 31f1719e39c3..6ec0a7bc0517 100644
--- a/pkgs/development/libraries/qoauth/default.nix
+++ b/pkgs/development/libraries/qoauth/default.nix
@@ -31,8 +31,10 @@ stdenv.mkDerivation rec {
   ];
   nativeBuildInputs = [ qmake ];
 
-  env.NIX_CFLAGS_COMPILE = "-I${qca-qt5}/include/Qca-qt5/QtCrypto";
-  NIX_LDFLAGS = "-lqca-qt5";
+  env = {
+    NIX_CFLAGS_COMPILE = "-I${qca-qt5}/include/Qca-qt5/QtCrypto";
+    NIX_LDFLAGS = "-lqca-qt5";
+  };
 
   dontWrapQtApps = true;
 
