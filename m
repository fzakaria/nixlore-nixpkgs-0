From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/64] python3Packages.zigpy-zboss: replace pyserial-asyncio with pyserial-asyncio-fast
Date: Fri, 31 Oct 2025 22:50:39 +0000
Message-ID: <457380.patch.43d83cb9590d@nixpkgs.nixlore.dev>
In-Reply-To: <457380@nixpkgs.nixlore.dev>
References: <457380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457380/commits/43d83cb9590d14eb3cddad9501c9b47014e4358a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zigpy-zboss/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/zigpy-zboss/default.nix b/pkgs/development/python-modules/zigpy-zboss/default.nix
index 0a7684367172..0bb39d5ccc2e 100644
--- a/pkgs/development/python-modules/zigpy-zboss/default.nix
+++ b/pkgs/development/python-modules/zigpy-zboss/default.nix
@@ -33,6 +33,12 @@ buildPythonPackage rec {
       excludes = [ "setup.cfg" ];
       hash = "sha256-aC0+FbbtuHDW3ApJDnTG3TUeNWhzecEYVuiSOik03uU=";
     })
+    (fetchpatch {
+      # https://github.com/kardia-as/zigpy-zboss/pull/67
+      name = "replace-pyserial-asyncio-with-pyserial-asyncio-fast.patch";
+      url = "https://github.com/kardia-as/zigpy-zboss/commit/d44ceb537dc16ce020f8c60a0ff35e88672f3455.patch";
+      hash = "sha256-aXWRtBLDr9NLIMNK/xtsYuy/hEB2zHU3YYcRKbguTTo=";
+    })
   ];
 
   pythonRemoveDeps = [ "async_timeout" ];
