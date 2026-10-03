From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3: specify meta.identifiers.cpeParts
Date: Sat, 03 Oct 2026 20:59:55 +0000
Message-ID: <569963.patch.4087ebd4aa99@nixpkgs.nixlore.dev>
In-Reply-To: <569963@nixpkgs.nixlore.dev>
References: <569963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569963/commits/4087ebd4aa995da049310ed438901de1a475927a
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 35a356e30a30..767b4f05a19e 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -882,5 +882,12 @@ stdenv.mkDerivation (finalAttrs: {
     broken =
       (lib.versions.minor version != "11" && stdenv.hostPlatform.isWindows)
       || (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isDarwin);
+
+    identifiers.cpeParts = {
+      vendor = "python";
+      product = "python";
+      inherit version;
+      update = "*";
+    };
   };
 })
