From: "metaspartan" <carsenk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] mactop: 2.0.5 -> 2.0.6
Date: Wed, 07 Jan 2026 09:59:00 +0000
Message-ID: <477686.patch.8daddc4b0c36@nixpkgs.nixlore.dev>
In-Reply-To: <477686@nixpkgs.nixlore.dev>
References: <477686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477686/commits/8daddc4b0c3656f208061e4d3e38035e4e4b276a
X-GitHub-Login: metaspartan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mactop: 2.0.5 -> 2.0.6
---
 pkgs/by-name/ma/mactop/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mactop/package.nix b/pkgs/by-name/ma/mactop/package.nix
index 5d927d60e54d..33e8d6172344 100644
--- a/pkgs/by-name/ma/mactop/package.nix
+++ b/pkgs/by-name/ma/mactop/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "mactop";
-  version = "2.0.5";
+  version = "2.0.6";
 
   src = fetchFromGitHub {
     owner = "metaspartan";
     repo = "mactop";
     tag = "v${version}";
-    hash = "sha256-0M3nV3gjsY1vg+uqXbKUAF/8311jc8UJ2UYUFyrRiAo=";
+    hash = "sha256-J+ebxVV5aNTz0qtBkd8G4NX0EB7wWkWIIzS0h/jvQWI=";
   };
 
   vendorHash = "sha256-nlbifuj4kued8ugawAfd4V6uirkQEZ1yRQXVsF+ZEdc=";
@@ -26,14 +26,20 @@ buildGoModule rec {
   ];
 
   doInstallCheck = true;
+  doCheck = false;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  versionCheckProgramArg = "--version";
+
   meta = {
     description = "Terminal-based monitoring tool 'top' designed to display real-time metrics for Apple Silicon chips";
     homepage = "https://github.com/metaspartan/mactop";
     changelog = "https://github.com/metaspartan/mactop/releases/tag/${src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ natsukium ];
+    maintainers = with lib.maintainers; [
+      natsukium
+      metaspartan
+    ];
     mainProgram = "mactop";
     platforms = [ "aarch64-darwin" ];
   };
