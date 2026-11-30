From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cocotb: mark unbroken on darwin
Date: Mon, 30 Nov 2026 08:23:41 +0000
Message-ID: <595457.patch.5125dd0c9bd7@nixpkgs.nixlore.dev>
In-Reply-To: <595457@nixpkgs.nixlore.dev>
References: <595457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595457/commits/5125dd0c9bd7bb539301254e65add48ca267f7f4
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the changes to the gnat bootstrap, the system now successfully builds
GHDL, the only dependency of cocotb that was making it fail on darwin
---
 pkgs/development/python-modules/cocotb/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
index 53bd3d1d5c3c..f77123b90824 100644
--- a/pkgs/development/python-modules/cocotb/default.nix
+++ b/pkgs/development/python-modules/cocotb/default.nix
@@ -85,7 +85,6 @@ buildPythonPackage rec {
     mainProgram = "cocotb-config";
     homepage = "https://github.com/cocotb/cocotb";
     license = lib.licenses.bsd3;
-    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [
       matthuszagh
       jleightcap
