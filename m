From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/48] python: enable override tests for cross compilation
Date: Mon, 12 Oct 2026 05:03:02 +0000
Message-ID: <573073.patch.750d2cc1b817@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/750d2cc1b8171631366de0d47064024248ed0059
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/tests.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index 7d28ccc1a6eb..2c10f168c93d 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -292,6 +292,7 @@ let
   );
 
 in
-lib.optionalAttrs (stdenv.hostPlatform == stdenv.buildPlatform) (
-  environmentTests // integrationTests // overrideTests // condaTests // editableTests
+overrideTests
+// lib.optionalAttrs (stdenv.hostPlatform == stdenv.buildPlatform) (
+  environmentTests // integrationTests // condaTests // editableTests
 )
