From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verible: fix build in darwin sandbox
Date: Tue, 20 Oct 2026 01:26:27 +0000
Message-ID: <576185.patch.a14c81d4a7bf@nixpkgs.nixlore.dev>
In-Reply-To: <576185@nixpkgs.nixlore.dev>
References: <576185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576185/commits/a14c81d4a7bfdfd2a9e32b2124437295a3b1ac4a
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verible/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
index 4914649da996..b6c40317dcfe 100644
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
