From: "hustlerone" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangowc: fix build when `enableXwayland = false`, correct providedSessions.
Date: Tue, 18 Nov 2025 09:19:18 +0000
Message-ID: <462834.patch.0aeb8cbc9807@nixpkgs.nixlore.dev>
In-Reply-To: <462834@nixpkgs.nixlore.dev>
References: <462834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462834/commits/0aeb8cbc9807f4f5ab019037a31e10ef3d3eca7f
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangowc/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mangowc/package.nix b/pkgs/by-name/ma/mangowc/package.nix
index bc0f9699129f..33f52cd1b5c0 100644
--- a/pkgs/by-name/ma/mangowc/package.nix
+++ b/pkgs/by-name/ma/mangowc/package.nix
@@ -57,10 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
     xwayland
   ];
 
+  mesonFlags = [
+    (lib.mesonEnable "xwayland" enableXWayland)
+  ];
+
   passthru = {
     providedSessions = [
-      "dwl"
-      "mangowc"
+      "mango"
     ];
   };
 
