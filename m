From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclone: disable self-update command
Date: Thu, 29 Oct 2026 10:18:21 +0000
Message-ID: <580452.patch.0eb5a49316d3@nixpkgs.nixlore.dev>
In-Reply-To: <580452@nixpkgs.nixlore.dev>
References: <580452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580452/commits/0eb5a49316d35f623a31647580ec5b367345de7b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rclone/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rc/rclone/package.nix b/pkgs/by-name/rc/rclone/package.nix
index 924978f00d6d..98cb9c59e727 100644
--- a/pkgs/by-name/rc/rclone/package.nix
+++ b/pkgs/by-name/rc/rclone/package.nix
@@ -44,9 +44,11 @@ buildGoModule (finalAttrs: {
     if stdenv.hostPlatform.isDarwin then (macfuse-stubs.override { isFuse3 = false; }) else fuse3
   );
 
-  tags =
-    lib.optionals (!stdenv.hostPlatform.isDarwin) [ "fuse3" ]
-    ++ lib.optionals enableCmount [ "cmount" ];
+  tags = [
+    "noselfupdate"
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ "fuse3" ]
+  ++ lib.optionals enableCmount [ "cmount" ];
 
   ldflags = [
     "-s"
