From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib.systems: Set default CPU extensions for powerpc64le to POWER8 level
Date: Sun, 14 Jun 2026 23:39:14 +0000
Message-ID: <531816.patch.7a96519bd959@nixpkgs.nixlore.dev>
In-Reply-To: <531816@nixpkgs.nixlore.dev>
References: <531816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531816/commits/7a96519bd95914406b72d45ca9af92a53fed56b5
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That way, we don't need to special case powerpc64le in every place where AltiVec / VSX support matters, and can just use the same <platform>.*Support checks for both 64-bit POWER targets.
---
 lib/systems/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 69f355d746ab..dd5d0d6b4a41 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -423,7 +423,14 @@ let
 
       }
       // mapAttrs (n: v: v final.parsed) inspect.predicates
-      // mapAttrs (n: v: v final.gcc.arch or final.gcc.cpu or "default") architectures.predicates
+      // (
+        let
+          defaultArchitectureTarget = if final.isPower64 && final.isLittleEndian then "power8" else "default";
+        in
+        mapAttrs (
+          n: v: v final.gcc.arch or final.gcc.cpu or defaultArchitectureTarget
+        ) architectures.predicates
+      )
       // args
       // {
         rust = rust // {
