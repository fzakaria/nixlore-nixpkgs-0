From: =?utf-8?q?Alexandru_Scvor=C8=9Bov?= <code@scvalex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns-providers.hetzner: 1.0.0 -> 2.0.0
Date: Fri, 13 Feb 2026 12:10:21 +0000
Message-ID: <490094.patch.1f836cf72c00@nixpkgs.nixlore.dev>
In-Reply-To: <490094@nixpkgs.nixlore.dev>
References: <490094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490094/commits/1f836cf72c0017ed8d02847909a6b705b3600a1b
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/providers/hetzner/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/hetzner/package.nix b/pkgs/by-name/oc/octodns/providers/hetzner/package.nix
index 1a7f65f67a56..ae896ef726d6 100644
--- a/pkgs/by-name/oc/octodns/providers/hetzner/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/hetzner/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hcloud,
   octodns,
   pytestCheckHook,
   requests,
@@ -11,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "octodns-hetzner";
-  version = "1.0.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-hetzner";
     tag = "v${version}";
-    hash = "sha256-JYVztSO38y4F+p0glgtT9/QRdt9uDnOziMFXxBikzLg=";
+    hash = "sha256-aWWT/LShHxWOfNhBr7vCeG9bA6yXEutO2NJic18szL8=";
   };
 
   build-system = [
@@ -28,6 +29,7 @@ buildPythonPackage rec {
   dependencies = [
     octodns
     requests
+    hcloud
   ];
 
   pythonImportsCheck = [ "octodns_hetzner" ];
