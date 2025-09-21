From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.verilogae: set updateScript
Date: Sun, 21 Sep 2025 01:48:31 +0000
Message-ID: <444832.patch.ec59920f5f83@nixpkgs.nixlore.dev>
In-Reply-To: <444832@nixpkgs.nixlore.dev>
References: <444832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444832/commits/ec59920f5f83bf53c93a6e3b572af9482ff318f1
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stops spurious robot PRs.
---
 pkgs/development/python-modules/verilogae/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
index b56db61dc137..2e159af68a70 100644
--- a/pkgs/development/python-modules/verilogae/default.nix
+++ b/pkgs/development/python-modules/verilogae/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  nix-update-script,
   setuptools-rust,
   rustPlatform,
   cargo,
@@ -60,6 +61,10 @@ buildPythonPackage rec {
 
   hardeningDisable = [ "pic" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Verilog-A tool useful for compact model parameter extraction";
     homepage = "https://man.sr.ht/~dspom/openvaf_doc/verilogae/";
