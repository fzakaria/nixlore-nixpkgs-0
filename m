From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verible: fix build in darwin sandbox
Date: Wed, 28 Oct 2026 20:18:38 +0000
Message-ID: <580219.patch.9916856efde8@nixpkgs.nixlore.dev>
In-Reply-To: <580219@nixpkgs.nixlore.dev>
References: <580219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580219/commits/9916856efde8248bf45ca73d3584d2752bdf451b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a14c81d4a7bfdfd2a9e32b2124437295a3b1ac4a)
---
 pkgs/by-name/ve/verible/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
index d4a04d6ab80d..f37ed96a205e 100644
--- a/pkgs/by-name/ve/verible/package.nix
+++ b/pkgs/by-name/ve/verible/package.nix
@@ -92,6 +92,10 @@ buildBazelPackage {
       verible/verilog/tools
   '';
 
+  preBuild = ''
+    patchShebangs $bazelOut/external/rules_cc*/cc/private/toolchain/generate_system_module_map.sh
+  '';
+
   removeRulesCC = false;
   bazelTargets = [ ":install-binaries" ];
   bazelBuildFlags = [ "-c opt" ];
