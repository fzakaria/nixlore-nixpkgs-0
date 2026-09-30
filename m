From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocksdb: license asl20 -> gpl2Only OR asl20
Date: Wed, 30 Sep 2026 08:40:29 +0000
Message-ID: <568535.patch.9d84a6f24fb4@nixpkgs.nixlore.dev>
In-Reply-To: <568535@nixpkgs.nixlore.dev>
References: <568535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568535/commits/9d84a6f24fb49b3fadf594ec9065f711a0d76d6e
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rocksdb/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rocksdb/package.nix b/pkgs/by-name/ro/rocksdb/package.nix
index 0162fa8da010..1a762263ab49 100644
--- a/pkgs/by-name/ro/rocksdb/package.nix
+++ b/pkgs/by-name/ro/rocksdb/package.nix
@@ -127,7 +127,12 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://rocksdb.org";
     description = "Library that provides an embeddable, persistent key-value store for fast storage";
     changelog = "https://github.com/facebook/rocksdb/raw/v${finalAttrs.version}/HISTORY.md";
-    license = lib.licenses.asl20;
+    license =
+      with lib.licenses;
+      OR [
+        gpl2Plus
+        asl20
+      ];
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       adev
