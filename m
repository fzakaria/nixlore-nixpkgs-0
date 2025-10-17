From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zeyple: patch renamed python stdlib feature
Date: Fri, 17 Oct 2025 18:44:44 +0000
Message-ID: <453011.patch.dc7922ec7618@nixpkgs.nixlore.dev>
In-Reply-To: <453011@nixpkgs.nixlore.dev>
References: <453011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453011/commits/dc7922ec7618f53e087dce8b8f87c1c53b566402
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeyple/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zeyple/package.nix b/pkgs/by-name/ze/zeyple/package.nix
index 7e72eae1652e..943cf8dc9c10 100644
--- a/pkgs/by-name/ze/zeyple/package.nix
+++ b/pkgs/by-name/ze/zeyple/package.nix
@@ -17,11 +17,17 @@ python3Packages.buildPythonApplication {
     sha256 = "0r2d1drg2zvwmn3zg0qb32i9mh03r5di9q1yszx23r32rsax9mxh";
   };
 
+  # SafeConfigParser was deprecated in Python 3.12: https://github.com/infertux/zeyple/issues/76
+  postPatch = ''
+    substituteInPlace zeyple/zeyple.py \
+      --replace-fail 'from configparser import SafeConfigParser' 'from configparser import ConfigParser as SafeConfigParser'
+  '';
+
   propagatedBuildInputs = [ python3Packages.gpgme ];
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 $src/zeyple/zeyple.py $out/bin/zeyple
+    install -Dm755 zeyple/zeyple.py $out/bin/zeyple
 
     runHook postInstall
   '';
