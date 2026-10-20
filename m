From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verible: patch shebang of rules_cc generate_system_module_map.sh
Date: Tue, 20 Oct 2026 18:04:54 +0000
Message-ID: <576494.patch.80a4e36a6145@nixpkgs.nixlore.dev>
In-Reply-To: <576494@nixpkgs.nixlore.dev>
References: <576494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576494/commits/80a4e36a614571b9f60d244b1603f8f5929dd923
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/ve/verible/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
index 4914649da996..62a54bf31160 100644
--- a/pkgs/by-name/ve/verible/package.nix
+++ b/pkgs/by-name/ve/verible/package.nix
@@ -101,6 +101,10 @@ buildBazelPackage {
   bazelTestFlags = [ "-c opt" ];
 
   buildAttrs = {
+    preConfigure = ''
+      patchShebangs $bazelOut/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh
+    '';
+
     installPhase = ''
       mkdir -p "$out/bin"
       .github/bin/simple-install.sh "$out/bin"
