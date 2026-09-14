From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmux-cssh: unstable-2015-10-15 -> unstable-2024-07-31, fix homepage, enable strictDeps, structuredAttrs
Date: Mon, 14 Sep 2026 13:38:49 +0000
Message-ID: <563213.patch.8fd0e0f746fa@nixpkgs.nixlore.dev>
In-Reply-To: <563213@nixpkgs.nixlore.dev>
References: <563213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563213/commits/8fd0e0f746fa9646f45d77227b12494bc3295b33
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmux-cssh/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tm/tmux-cssh/package.nix b/pkgs/by-name/tm/tmux-cssh/package.nix
index bf874600c678..73076213a7d6 100644
--- a/pkgs/by-name/tm/tmux-cssh/package.nix
+++ b/pkgs/by-name/tm/tmux-cssh/package.nix
@@ -8,15 +8,18 @@
 
 stdenv.mkDerivation {
   pname = "tmux-cssh";
-  version = "unstable-2015-10-15";
+  version = "0-unstable-2024-07-31";
 
   src = fetchFromGitHub {
     owner = "zinic";
     repo = "tmux-cssh";
-    rev = "21750733c5b6fa2fe23b9e50ce69d8564f2f742a";
-    hash = "sha256-Rz4n87aYZLkF0TQNl5F80gJwXHYWEes67EwkUh9ptSw=";
+    rev = "2841d12a20e15a3a7778e3b0d9222889a12173b1";
+    hash = "sha256-4w4P4ss6ou6CfHDMsgVRiOF+/xLxINzS0Qu79LXW1X4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
@@ -26,7 +29,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    homepage = "https://github.com/dennishafemann/tmux-cssh";
+    homepage = "https://github.com/zinic/tmux-cssh";
     description = "SSH to multiple hosts at the same time using tmux";
 
     longDescription = ''
