From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: enable strictDeps and __structuredAttrs on unwrapped derivation
Date: Wed, 14 Oct 2026 15:54:09 +0000
Message-ID: <574046.patch.d2d009fc3718@nixpkgs.nixlore.dev>
In-Reply-To: <574046@nixpkgs.nixlore.dev>
References: <574046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574046/commits/d2d009fc3718dfc8218a1b66efe328d5576a0c0c
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 6f00169e38f4..caf4ea1bce03 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -16,6 +16,7 @@ let
       acl,
       autoconf,
       automake,
+      bashNonInteractive,
       bison,
       flex,
       libtool,
@@ -232,6 +233,9 @@ let
 
           inherit version;
 
+          strictDeps = true;
+          __structuredAttrs = true;
+
           enableParallelBuilding = true;
 
           nativeBuildInputs = [
@@ -245,8 +249,11 @@ let
           ];
 
           buildInputs =
+            # Used to patch shebangs
+            [ bashNonInteractive ]
+
             # PCRE extension
-            [ pcre2 ]
+            ++ [ pcre2 ]
 
             # Enable sapis
             ++ lib.optionals pearSupport [ libxml2.dev ]
