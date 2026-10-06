From: "Aali Ansari" <sigmatotal1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ketch: 0.14.0 -> 0.18.1
Date: Tue, 06 Oct 2026 05:26:08 +0000
Message-ID: <570769.patch.ae0b4be5b6a5@nixpkgs.nixlore.dev>
In-Reply-To: <570769@nixpkgs.nixlore.dev>
References: <570769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570769/commits/ae0b4be5b6a5c8cb71b8514dada88784fda0bab3
X-GitHub-Login: oakshortbow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/1broseidon/ketch/releases/tag/v0.18.1
---
 pkgs/by-name/ke/ketch/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/ketch/package.nix b/pkgs/by-name/ke/ketch/package.nix
index aab8928b6087..9d5a4c41e149 100644
--- a/pkgs/by-name/ke/ketch/package.nix
+++ b/pkgs/by-name/ke/ketch/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ketch";
-  version = "0.14.0";
+  version = "0.18.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "1broseidon";
     repo = "ketch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SBf9PYBcZ+odOLLdafI6dRczpyYZSYP5zo/0PAEWAiU=";
+    hash = "sha256-vXSYQJBZ0Eypy3S0qvJUEEk9SZnnIWmQ5DU3TGyuwfk=";
   };
 
-  vendorHash = "sha256-Kk7fY27y1ziJEMpwRUoGfslGYYQdayLDuuRvNyfiAy8=";
+  vendorHash = "sha256-NqZlxCbXfH4OJQGEVQwA6uu5LLlKDmwGYDRM6V8U/+4=";
 
   ldflags = [
     "-s"
@@ -27,6 +27,12 @@ buildGoModule (finalAttrs: {
     "-X github.com/1broseidon/ketch/cmd.version=${finalAttrs.version}"
   ];
 
+  # fixes failing test https://github.com/1broseidon/ketch/blob/3722f58c1ff5c6b14b687ca3f925587996033536/cmd/config_golden_test.go#L33
+  # precedent: https://github.com/NixOS/nixpkgs/blob/bbc4e5521d1a4c19312d0ada5ac3e5c214ea0fa0/pkgs/by-name/gr/grype/package.nix#L80
+  preCheck = ''
+    unset ldflags
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
