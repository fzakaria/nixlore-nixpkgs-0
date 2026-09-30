From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] redis: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:26 +0000
Message-ID: <568700.patch.88faae11d201@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/88faae11d201ce8bbe778fb276bb2d90f34b5adb
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redis/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index 89dc58763bd0..aa40f0a6d4b1 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -151,5 +151,11 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/redis/redis/releases/tag/${finalAttrs.version}";
     mainProgram = "redis-cli";
     teams = [ lib.teams.redis ];
+    identifiers.cpeParts = {
+      vendor = "redis";
+      product = "redis";
+      inherit (finalAttrs) version;
+      update = "*";
+    };
   };
 })
