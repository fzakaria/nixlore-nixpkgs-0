From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] do-agent: 3.18.16 -> 3.18.17
Date: Sun, 08 Nov 2026 09:17:05 +0000
Message-ID: <584876.patch.ef4ae8336d16@nixpkgs.nixlore.dev>
In-Reply-To: <584876@nixpkgs.nixlore.dev>
References: <584876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584876/commits/ef4ae8336d167c64709ef8fde15ba87bb611e15c
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/do/do-agent/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/do-agent/package.nix b/pkgs/by-name/do/do-agent/package.nix
index 1ba6d5d47ad5..4ee14e5463e3 100644
--- a/pkgs/by-name/do/do-agent/package.nix
+++ b/pkgs/by-name/do/do-agent/package.nix
@@ -2,17 +2,18 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "do-agent";
-  version = "3.18.16";
+  version = "3.18.17";
 
   src = fetchFromGitHub {
     owner = "digitalocean";
     repo = "do-agent";
-    rev = finalAttrs.version;
-    sha256 = "sha256-ciOeyE+mampH80meOAFvULhnKTulz3hSvfWkdmFose0=";
+    tag = finalAttrs.version;
+    sha256 = "sha256-P+AirJUMmCIitsHyGbAD8KK4ab/Vk7c8xZG1FhgUDPE=";
   };
 
   ldflags = [
@@ -27,6 +28,9 @@ buildGoModule (finalAttrs: {
     install -Dm444 -t $out/lib/systemd/system $src/packaging/etc/systemd/system/do-agent.service
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "DigitalOcean droplet system metrics agent";
     mainProgram = "do-agent";
