From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] s5cmd: add versionCheckHook
Date: Mon, 13 Apr 2026 21:50:19 +0000
Message-ID: <509745.patch.c63e6ea540a5@nixpkgs.nixlore.dev>
In-Reply-To: <509745@nixpkgs.nixlore.dev>
References: <509745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509745/commits/c63e6ea540a5e91676119827133c62908e30d154
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case the required ldflags option will change, this hook will catch that.
---
 pkgs/by-name/s5/s5cmd/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/s5/s5cmd/package.nix b/pkgs/by-name/s5/s5cmd/package.nix
index 11744dc11fe3..fbd0fa11d0f8 100644
--- a/pkgs/by-name/s5/s5cmd/package.nix
+++ b/pkgs/by-name/s5/s5cmd/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -25,6 +26,10 @@ buildGoModule (finalAttrs: {
   # Fix tests creating network sockets on macOS
   __darwinAllowLocalNetworking = true;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = [ "version" ];
+
   meta = {
     homepage = "https://github.com/peak/s5cmd";
     description = "Parallel S3 and local filesystem execution tool";
