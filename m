From: "Linus Vettiger" <linus4123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] loganalyzer: Fix output binary on darwin
Date: Sat, 16 May 2026 14:22:34 +0000
Message-ID: <520943.patch.969c15793d67@nixpkgs.nixlore.dev>
In-Reply-To: <520943@nixpkgs.nixlore.dev>
References: <520943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520943/commits/969c15793d6737be7c24b2ca6ec3447e7c1bd358
X-GitHub-Login: Linschlager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/loganalyzer/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/loganalyzer/default.nix b/pkgs/development/tools/loganalyzer/default.nix
index 818dd1052520..34c6021f02fd 100644
--- a/pkgs/development/tools/loganalyzer/default.nix
+++ b/pkgs/development/tools/loganalyzer/default.nix
@@ -41,9 +41,17 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "INSTALL_ROOT=$(out)" ];
 
-  postInstall = ''
-    ln -s $out/bin/LogAnalyzer $out/bin/loganalyzer
-  '';
+  postInstall =
+    let
+      outBin =
+        if stdenv.hostPlatform.isDarwin then
+          "LogAnalyzer.app/Contents/MacOS/LogAnalyzer"
+        else
+          "LogAnalyzer";
+    in
+    ''
+      ln -s $out/bin/${outBin} $out/bin/loganalyzer
+    '';
 
   meta = {
     description = "Tool that helps you to analyze your log files by reducing the content with patterns you define";
