From: "dmkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtwebapp: bump cxx version used for darwin
Date: Thu, 30 Jul 2026 20:37:25 +0000
Message-ID: <547524.patch.e828cc631764@nixpkgs.nixlore.dev>
In-Reply-To: <547524@nixpkgs.nixlore.dev>
References: <547524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547524/commits/e828cc631764757683df5f9ab7a9e942ae4e29ca
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtwebapp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/qt/qtwebapp/package.nix b/pkgs/by-name/qt/qtwebapp/package.nix
index 52b17e7c0403..b5a059d15777 100644
--- a/pkgs/by-name/qt/qtwebapp/package.nix
+++ b/pkgs/by-name/qt/qtwebapp/package.nix
@@ -27,6 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
       INSTALLS += target
     }
     EOF
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace QtWebApp.pro \
+      --replace-fail "QMAKE_CXXFLAGS += -std=c++11" "QMAKE_CXXFLAGS += -std=c++20" \
+      --replace-fail "CONFIG += c++11" "CONFIG += c++20"
   '';
 
   nativeBuildInputs = [
