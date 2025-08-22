From: "iamanaws" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mongodb-tools: add updateScript, add iamanaws as a maintainer
Date: Fri, 22 Aug 2025 06:23:22 +0000
Message-ID: <435790.patch.32e24204843a@nixpkgs.nixlore.dev>
In-Reply-To: <435790@nixpkgs.nixlore.dev>
References: <435790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435790/commits/32e24204843acdd31cd118ec8f94f26493e92533
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-tools/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mongodb-tools/package.nix b/pkgs/by-name/mo/mongodb-tools/package.nix
index f45fbaf55695..5454fcd1e6a5 100644
--- a/pkgs/by-name/mo/mongodb-tools/package.nix
+++ b/pkgs/by-name/mo/mongodb-tools/package.nix
@@ -5,6 +5,7 @@
   openssl,
   pkg-config,
   libpcap,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -52,10 +53,15 @@ buildGoModule rec {
       runHook postBuild
     '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/mongodb/mongo-tools";
     description = "Tools for the MongoDB";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ bryanasdev000 ];
+    maintainers = with lib.maintainers; [
+      bryanasdev000
+      iamanaws
+    ];
   };
 }
