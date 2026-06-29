From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdarr{,-node,-server}: add nixosTest to passthru.tests
Date: Mon, 29 Jun 2026 11:50:34 +0000
Message-ID: <536630.patch.cb497649af72@nixpkgs.nixlore.dev>
In-Reply-To: <536630@nixpkgs.nixlore.dev>
References: <536630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536630/commits/cb497649af724f987de5c319da3db51e699b8c7d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdarr/package.nix | 1 +
 pkgs/tools/misc/tdarr/common.nix  | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/by-name/td/tdarr/package.nix b/pkgs/by-name/td/tdarr/package.nix
index dec4a5163a38..0ab94d1f4051 100644
--- a/pkgs/by-name/td/tdarr/package.nix
+++ b/pkgs/by-name/td/tdarr/package.nix
@@ -18,6 +18,7 @@ symlinkJoin {
   passthru = {
     server = tdarr-server;
     node = tdarr-node;
+    tests = tdarr-server.tests or { } // tdarr-node.tests or { };
   };
 
   meta = {
diff --git a/pkgs/tools/misc/tdarr/common.nix b/pkgs/tools/misc/tdarr/common.nix
index 06057ded501e..6c4b35b95834 100644
--- a/pkgs/tools/misc/tdarr/common.nix
+++ b/pkgs/tools/misc/tdarr/common.nix
@@ -25,6 +25,7 @@
   perl,
   apprise,
   openssl,
+  nixosTests,
 }:
 {
   pname,
@@ -199,6 +200,7 @@ stdenv.mkDerivation (finalAttrs: {
       command = [ ./update-hashes.sh ];
       supportedFeatures = [ "commit" ];
     };
+    tests.nixos = nixosTests.tdarr;
   }
   // passthru;
 
