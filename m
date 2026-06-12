From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amphetype: conditionally include qtwayland in buildInputs
Date: Fri, 12 Jun 2026 06:32:47 +0000
Message-ID: <530944.patch.3f6c397ab000@nixpkgs.nixlore.dev>
In-Reply-To: <530944@nixpkgs.nixlore.dev>
References: <530944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530944/commits/3f6c397ab0003fcfcb6435f05a04df22f2e70141
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amphetype/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amphetype/package.nix b/pkgs/by-name/am/amphetype/package.nix
index c3e8dd6d6508..871eca26ea16 100644
--- a/pkgs/by-name/am/amphetype/package.nix
+++ b/pkgs/by-name/am/amphetype/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   copyDesktopItems,
   fetchFromGitLab,
   makeDesktopItem,
@@ -28,7 +29,8 @@ python3Packages.buildPythonApplication {
     qt5.wrapQtAppsHook
   ];
 
-  buildInputs = [
+  # qtwayland is a Linux-only Qt platform plugin; it is unsupported on Darwin.
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     qt5.qtwayland
   ];
 
