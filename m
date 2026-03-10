From: "Nathan Cobb" <pigmated@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] ufbt: formatted package file
Date: Tue, 10 Mar 2026 01:22:24 +0000
Message-ID: <498413.patch.ef1f8e835df6@nixpkgs.nixlore.dev>
In-Reply-To: <498413@nixpkgs.nixlore.dev>
References: <498413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498413/commits/ef1f8e835df691eae819cc3c701d710495eeda9f
X-GitHub-Login: Pignated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/ufbt/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
index bfe874d4771a..e9c18af72cab 100644
--- a/pkgs/by-name/uf/ufbt/package.nix
+++ b/pkgs/by-name/uf/ufbt/package.nix
@@ -79,7 +79,7 @@ python3Packages.buildPythonApplication rec {
   dontWrapPythonPrograms = true;
   __structuredAttrs = true;
 
-postFixup = ''
+  postFixup = ''
     wrapProgram "$out/bin/ufbt" \
       --set FBT_NOENV "1" \
       --set UFBT_SDK_PATH "${flipper-sdk}" \
@@ -90,7 +90,16 @@ postFixup = ''
       --set UFBT_HEATSHRINK "${lib.getBin heatshrink}/bin/heatshrink" \
       --set UFBT_TOOLCHAIN_BINDIR "${gcc-arm-13-2}/bin" \
       --prefix PYTHONPATH : "${scons}/lib/python${python3.pythonVersion}/site-packages" \
-      --prefix PATH : "${lib.makeBinPath [ ufbt-python gcc-arm-13-2 dfu-util openocd llvmPackages.clang-unwrapped heatshrink ]}" \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          ufbt-python
+          gcc-arm-13-2
+          dfu-util
+          openocd
+          llvmPackages.clang-unwrapped
+          heatshrink
+        ]
+      }" \
       --set UFBT_HOME ".ufbt_state"
   '';
   meta = with lib; {
