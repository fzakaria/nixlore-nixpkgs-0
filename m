From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] nixos-vars: add meta attribute
Date: Wed, 29 Jul 2026 18:52:12 +0000
Message-ID: <547171.patch.1d4257b08210@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/1d4257b082107e74725e8f9b02d4f7ceebaa8fb0
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-vars/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-vars/package.nix b/pkgs/by-name/ni/nixos-vars/package.nix
index 7e0496d79866..fdee175cb622 100644
--- a/pkgs/by-name/ni/nixos-vars/package.nix
+++ b/pkgs/by-name/ni/nixos-vars/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkShell,
   nixosTests,
   python3,
@@ -40,4 +41,15 @@ python3Packages.buildPythonApplication {
 
   # This is perhaps not a good idea?
   passthru.jsonify = import ./src/nix_vars/nix/jsonify.nix;
+
+  meta = {
+    description = "NixOS secret management abstraction";
+    homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ni/nixos-vars";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      lassulus
+      prescientmoon
+    ];
+    mainProgram = "nix-vars";
+  };
 }
