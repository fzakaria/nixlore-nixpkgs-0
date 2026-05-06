From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fltrdr: enable darwin support
Date: Wed, 06 May 2026 10:37:22 +0000
Message-ID: <517258.patch.0cf64ba97304@nixpkgs.nixlore.dev>
In-Reply-To: <517258@nixpkgs.nixlore.dev>
References: <517258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517258/commits/0cf64ba9730416050bd68abeae05c794806b65a1
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fltrdr/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fltrdr/default.nix b/pkgs/tools/misc/fltrdr/default.nix
index 399536b0d5a5..66908fbef4f8 100644
--- a/pkgs/tools/misc/fltrdr/default.nix
+++ b/pkgs/tools/misc/fltrdr/default.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    sed -i '/stdc++fs/d' CMakeLists.txt
+  '';
+
   meta = {
     homepage = "https://octobanana.com/software/fltrdr";
     description = "TUI text reader for the terminal";
@@ -39,7 +43,7 @@ stdenv.mkDerivation rec {
       setting.
     '';
 
-    platforms = lib.platforms.linux; # can only test linux
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.matthiasbeyer ];
     mainProgram = "fltrdr";
