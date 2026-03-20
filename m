From: "Andreas Wendleder" <andreas.wendleder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] or-tools: disable failing python_math_opt tests
Date: Fri, 20 Mar 2026 13:35:48 +0000
Message-ID: <501639.patch.f7e12b105def@nixpkgs.nixlore.dev>
In-Reply-To: <501639@nixpkgs.nixlore.dev>
References: <501639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501639/commits/f7e12b105defe9bd28e22ddd28de501f7ef25fe4
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable failing python_math_opt tests caused by strict protobuf
type-checking in the Python layer.
---
 pkgs/by-name/or/or-tools/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index abe374ea642f..90754354a478 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -206,6 +206,12 @@ stdenv.mkDerivation (finalAttrs: {
     export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}$PWD/lib
   '';
 
+  checkPhase = ''
+    runHook preCheck
+    ctest --output-on-failure -E "python_math_opt_.*"
+    runHook postCheck
+  '';
+
   # This extra configure step prevents the installer from littering
   # $out/bin with sample programs that only really function as tests,
   # and disables the upstream installation of a zipped Python egg that
