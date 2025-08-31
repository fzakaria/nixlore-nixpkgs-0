From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mautrix: 0.20.7 -> 0.20.8
Date: Sun, 31 Aug 2025 12:51:33 +0000
Message-ID: <438890.patch.51ee06123edb@nixpkgs.nixlore.dev>
In-Reply-To: <438890@nixpkgs.nixlore.dev>
References: <438890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438890/commits/51ee06123edb4473f2003d577dedcc84875c45a5
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/mautrix/python/releases/tag/v0.20.8
---
 pkgs/development/python-modules/mautrix/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
index 4f1e65cd8465..7925ccdefc57 100644
--- a/pkgs/development/python-modules/mautrix/default.nix
+++ b/pkgs/development/python-modules/mautrix/default.nix
@@ -19,6 +19,7 @@
   aiosqlite,
   asyncpg,
   ruamel-yaml,
+  fetchpatch,
 
   withOlm ? false,
 }:
@@ -37,6 +38,13 @@ buildPythonPackage rec {
     hash = "sha256-giK8JZ6nzsA8SV6CzDNEbJmbwDju9t6fLJr/oXNjvKs=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/mautrix/python/commit/0349445bd6992ac8f294582e85c3f61ce5c863b3.patch";
+      hash = "sha256-JYuFuzdwnyOdnxWg094uVKcaGza6I6hNUXUp75msRTI=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
