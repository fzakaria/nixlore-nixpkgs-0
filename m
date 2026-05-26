From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] build-support/dart: remove assertMsg usage
Date: Tue, 26 May 2026 18:28:31 +0000
Message-ID: <524535.patch.e21c64b29139@nixpkgs.nixlore.dev>
In-Reply-To: <524535@nixpkgs.nixlore.dev>
References: <524535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524535/commits/e21c64b291390d0c53c5f82f87c99f76ce11a4ec
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/pub2nix/pubspec-lock.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
index 456236e18e5e..73788f535a90 100644
--- a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
+++ b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
@@ -94,8 +94,9 @@ let
 
   mkPathDependencySource =
     name: details:
-    assert lib.assertMsg details.description.relative
-      "Only relative paths are supported - ${name} has an absolue path!";
+    assert
+      details.description.relative
+      || throw "Only relative paths are supported - ${name} has an absolue path!";
     (
       if lib.isDerivation src then
         src
