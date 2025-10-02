From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clojure: restore `jdk` with override in all-packages
Date: Thu, 02 Oct 2025 01:25:21 +0000
Message-ID: <447873.patch.dbd909b3f472@nixpkgs.nixlore.dev>
In-Reply-To: <447873@nixpkgs.nixlore.dev>
References: <447873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447873/commits/dbd909b3f472f12395c799075d89462ad6831d80
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke some out-of-tree packages that expect
to be able to override a `jdk` attribute.

See the discussion at
https://github.com/NixOS/nixpkgs/commit/a4dd7db0dc40f13289806c91c67a8bdd6f38ce96#commitcomment-166836083
---
 pkgs/development/interpreters/clojure/default.nix | 6 +-----
 pkgs/top-level/all-packages.nix                   | 7 ++++++-
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/default.nix b/pkgs/development/interpreters/clojure/default.nix
index 7a0bdcf58860..6d356626ed2f 100644
--- a/pkgs/development/interpreters/clojure/default.nix
+++ b/pkgs/development/interpreters/clojure/default.nix
@@ -4,15 +4,11 @@
   bashNonInteractive,
   fetchurl,
   installShellFiles,
-  jdk21,
+  jdk,
   rlwrap,
   makeWrapper,
   writeScript,
 }:
-let
-  # set this to an LTS version of java
-  jdk = jdk21;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clojure";
   version = "1.12.2.1565";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b68b2fe15612..c8e36b72bd8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5812,7 +5812,12 @@ with pkgs;
     xeus-cling
     ;
 
-  clojure = callPackage ../development/interpreters/clojure { };
+  clojure = callPackage ../development/interpreters/clojure {
+    # set this to an LTS version of java
+    # Be careful if you remove this, out-of-tree consumers expect to
+    # be able to override `jdk`.
+    jdk = jdk21;
+  };
 
   clooj = callPackage ../development/interpreters/clojure/clooj.nix { };
 
