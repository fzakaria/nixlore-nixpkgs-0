From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.trivial-builders.writeShellApplication.entries.test-meta: avoid duplicated and hard-coded value assertion
Date: Thu, 13 Nov 2025 00:52:13 +0000
Message-ID: <461095.patch.96881b7022c9@nixpkgs.nixlore.dev>
In-Reply-To: <461095@nixpkgs.nixlore.dev>
References: <461095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461095/commits/96881b7022c98b49587fa302e8d3b885753dadb2
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The meta.description assertion has been broken at least twice
during tree-wide meta.description linting.
Let's address the root cause by comparing the meta attributes
with the specified arguments.

(cherry picked from commit 8a3dbe81d5cf9218505fdc538163583ec6a668be)
---
 .../trivial-builders/test/writeShellApplication.nix        | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/test/writeShellApplication.nix b/pkgs/build-support/trivial-builders/test/writeShellApplication.nix
index fa0750ace950..ebb87f19be6b 100644
--- a/pkgs/build-support/trivial-builders/test/writeShellApplication.nix
+++ b/pkgs/build-support/trivial-builders/test/writeShellApplication.nix
@@ -35,14 +35,15 @@ in
 linkFarm "writeShellApplication-tests" {
   test-meta =
     let
-      script = writeShellApplication {
+      args = {
         name = "test-meta";
         text = "";
         meta.description = "A test for the `writeShellApplication` `meta` argument.";
       };
+      script = writeShellApplication args;
     in
-    assert script.meta.mainProgram == "test-meta";
-    assert script.meta.description == "A test for the `writeShellApplication` `meta` argument.";
+    assert script.meta.mainProgram == args.name;
+    assert script.meta.description == args.meta.description;
     script;
 
   test-runtime-inputs = checkShellApplication {
