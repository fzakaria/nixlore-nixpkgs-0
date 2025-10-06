From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pingtcp: modernize
Date: Mon, 06 Oct 2025 13:20:56 +0000
Message-ID: <449136.patch.466a9d2487cf@nixpkgs.nixlore.dev>
In-Reply-To: <449136@nixpkgs.nixlore.dev>
References: <449136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449136/commits/466a9d2487cfc55a1097333992f7bae9d542e04a
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pingtcp/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pi/pingtcp/package.nix b/pkgs/by-name/pi/pingtcp/package.nix
index 0fa922483fcc..61b20202b463 100644
--- a/pkgs/by-name/pi/pingtcp/package.nix
+++ b/pkgs/by-name/pi/pingtcp/package.nix
@@ -5,15 +5,15 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pingtcp";
   version = "0.0.3";
 
   src = fetchFromGitHub {
     owner = "LanetNetwork";
     repo = "pingtcp";
-    sha256 = "1cv84n30y03s1b83apxxyn2jv5ss1pywsahrfrpkb6zcgzzrcqn8";
-    tag = "v${version}";
+    hash = "sha256-yGKW/3/smzVvdhkqzf0NWpcthfW9XzXQCnoAD4YlaLM=";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
   };
 
@@ -30,11 +30,11 @@ stdenv.mkDerivation rec {
     install -Dm644 {..,$out/share/doc/pingtcp}/README.md
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Measure TCP handshake time";
     homepage = "https://github.com/LanetNetwork/pingtcp";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
     mainProgram = "pingtcp";
   };
-}
+})
