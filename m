From: "techknowlogick" <git@tklk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomad: 1.10.3 -> 1.10.4
Date: Thu, 14 Aug 2025 12:26:05 +0000
Message-ID: <433644.patch.20663ce41d57@nixpkgs.nixlore.dev>
In-Reply-To: <433644@nixpkgs.nixlore.dev>
References: <433644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433644/commits/20663ce41d578ae319e443763078c923f5202b11
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/nomad/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
index 9f34af0fa64c..b8b35cd81e80 100644
--- a/pkgs/applications/networking/cluster/nomad/default.nix
+++ b/pkgs/applications/networking/cluster/nomad/default.nix
@@ -40,10 +40,10 @@ let
           inherit hash;
         };
 
-        # Nomad requires Go 1.24.4, but nixpkgs doesn't have it in unstable yet.
+        # Nomad requires Go 1.24.6, but nixpkgs doesn't have it in unstable yet.
         postPatch = ''
           substituteInPlace go.mod \
-            --replace-warn "go 1.24.4" "go 1.24.3"
+            --replace-warn "go 1.24.6" "go 1.24.5"
         '';
 
         nativeBuildInputs = [ installShellFiles ];
@@ -91,9 +91,9 @@ rec {
 
   nomad_1_10 = generic {
     buildGoModule = buildGo124Module;
-    version = "1.10.3";
-    hash = "sha256-sDOo7b32H/d5OJ6CRyga1rZZk55bFTi4ynHL/aIH87w=";
-    vendorHash = "sha256-bpCnpeRk329vUd9e6x7iCh+1ouSGd4o4Hq79K0qchJ8=";
+    version = "1.10.4";
+    hash = "sha256-lQtKSU0wcrU+HEUc6N/svpf5uAaWK68G5kY/tI2Sy8Q=";
+    vendorHash = "sha256-tclD02oinoypx80TLni+DUpB5mYKRBqsmScp2VsUDc0=";
     license = lib.licenses.bsl11;
     passthru.tests.nomad = nixosTests.nomad;
     preCheck = ''
