From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixd: fix the build against `boost-1.89`
Date: Fri, 06 Feb 2026 06:28:23 +0000
Message-ID: <487541.patch.4d93eb267478@nixpkgs.nixlore.dev>
In-Reply-To: <487541@nixpkgs.nixlore.dev>
References: <487541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487541/commits/4d93eb267478d70c37e1a74057ab7b6fa13b0741
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build in` staging` fails as:

    In file included from ../lib/Controller/DocumentHighlight.cpp:10:
    ../include/nixd/Controller/Controller.h:139:48: error: 'default_thread_pool_size' is not a member of 'boost::asio::detail'
      139 |       static_cast<size_t>(boost::asio::detail::default_thread_pool_size())};
          |                                                ^~~~~~~~~~~~~~~~~~~~~~~~

Co-authored-by: Doron Behar <doron.behar@gmail.com>
---
 .../tools/language-servers/nixd/default.nix          | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index 35a022a5d87a..acfc2f504593 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   boost,
   gtest,
@@ -133,6 +134,17 @@ in
     // {
       pname = "nixd";
 
+      patches = [
+        # Pull upstream fix for boost-1.89 & boost 1.87 support:
+        #   https://github.com/nix-community/nixd/pull/783
+        (fetchpatch {
+          name = "boost-1.89.patch";
+          url = "https://github.com/nix-community/nixd/commit/11dfdf5f2db2e0fc1fea0349fb68739a9c747a41.patch";
+          hash = "sha256-aCb9wRKqZSuUXmamzjpYe0vRqEQh4tenwoScv+juYK8=";
+          stripLen = 1;
+        })
+      ];
+
       sourceRoot = "${common.src.name}/nixd";
 
       buildInputs = [
