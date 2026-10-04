From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tempo: fix license
Date: Sun, 04 Oct 2026 09:46:08 +0000
Message-ID: <570105.patch.17a1e83d066f@nixpkgs.nixlore.dev>
In-Reply-To: <570105@nixpkgs.nixlore.dev>
References: <570105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570105/commits/17a1e83d066f49c78daee14345deb3a7b91637b2
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/te/tempo/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tempo/package.nix b/pkgs/by-name/te/tempo/package.nix
index 56e14dd80939..4712307685eb 100644
--- a/pkgs/by-name/te/tempo/package.nix
+++ b/pkgs/by-name/te/tempo/package.nix
@@ -42,7 +42,12 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "High volume, minimal dependency trace storage";
     changelog = "https://github.com/grafana/tempo/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.asl20;
+    license =
+      with lib.licenses;
+      AND [
+        agpl3Only
+        asl20
+      ];
     homepage = "https://grafana.com/oss/tempo/";
     maintainers = [ lib.maintainers.kashw2 ];
   };
