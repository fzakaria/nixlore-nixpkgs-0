From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elogind: fix license
Date: Mon, 12 Oct 2026 18:47:43 +0000
Message-ID: <573311.patch.827b289ba5db@nixpkgs.nixlore.dev>
In-Reply-To: <573311@nixpkgs.nixlore.dev>
References: <573311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573311/commits/827b289ba5db58cf9d61301dd08d81798fa6888e
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/el/elogind/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/elogind/package.nix b/pkgs/by-name/el/elogind/package.nix
index 2353b50efeea..aea7b9cb9bb8 100644
--- a/pkgs/by-name/el/elogind/package.nix
+++ b/pkgs/by-name/el/elogind/package.nix
@@ -135,7 +135,13 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/elogind/elogind";
     description = "systemd project's 'logind', extracted to a standalone package";
     platforms = lib.platforms.linux; # probably more
-    license = lib.licenses.lgpl21Plus;
+    license =
+      with lib.licenses;
+      AND [
+        lgpl21Plus
+        publicDomain
+        cc0
+      ];
     maintainers = with lib.maintainers; [ nh2 ];
   };
 })
