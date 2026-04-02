From: "carschandler" <92899389+carschandler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] livekit-cli: 1.5.1 -> 2.16.0; modernize
Date: Thu, 02 Apr 2026 16:13:01 +0000
Message-ID: <506053.patch.902d3e6ee902@nixpkgs.nixlore.dev>
In-Reply-To: <506053@nixpkgs.nixlore.dev>
References: <506053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506053/commits/902d3e6ee902b4f96e65b7a7417de4f13cc989b9
X-GitHub-Login: carschandler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit-cli/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/livekit-cli/package.nix b/pkgs/by-name/li/livekit-cli/package.nix
index 1ccfb512fc15..a7778a7df4f5 100644
--- a/pkgs/by-name/li/livekit-cli/package.nix
+++ b/pkgs/by-name/li/livekit-cli/package.nix
@@ -2,28 +2,35 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
+  testers,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "livekit-cli";
-  version = "1.5.1";
+  version = "2.16.0";
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "livekit-cli";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-J5tg3nm2pEemEZcIpObcxH+G4ByzvUtoSyy92CcWr6M=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qGxRNsVnrDl8N0hAh8WjumDvaL7Zs90HaRmXORvUWZs=";
   };
 
-  vendorHash = "sha256-ywHTIuiZaoY3p7hTsnImcCpuwMXHQZcnRsWerIlOU4o=";
+  vendorHash = "sha256-6posDd3z2seRvGuWLsmPD5wOz4RVF4ulvmfTqWN29hE=";
 
-  subPackages = [ "cmd/livekit-cli" ];
+  subPackages = [ "cmd/lk" ];
+
+  passthru.updateScript = nix-update-script { };
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
 
   meta = {
     description = "Command line interface to LiveKit";
     homepage = "https://livekit.io/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mgdelacroix ];
-    mainProgram = "livekit-cli";
+    maintainers = with lib.maintainers; [
+      mgdelacroix
+    ];
+    mainProgram = "lk";
   };
 })
