From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] brutalmaze: replace pygame with pygame-ce
Date: Thu, 01 Jan 2026 15:26:46 +0000
Message-ID: <475917.patch.5416e43ab3ce@nixpkgs.nixlore.dev>
In-Reply-To: <475917@nixpkgs.nixlore.dev>
References: <475917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475917/commits/5416e43ab3cea9daf440ce17a3b7ebc4be693882
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/br/brutalmaze/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brutalmaze/package.nix b/pkgs/by-name/br/brutalmaze/package.nix
index 4553285e0453..1266b4cce2a5 100644
--- a/pkgs/by-name/br/brutalmaze/package.nix
+++ b/pkgs/by-name/br/brutalmaze/package.nix
@@ -17,6 +17,11 @@ python312Packages.buildPythonApplication rec {
     sha256 = "1m105iq378mypj64syw59aldbm6bj4ma4ynhc50gafl656fabg4y";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "pygame" "pygame-ce"
+  '';
+
   nativeBuildInputs = with python312Packages; [
     flit-core
   ];
@@ -24,7 +29,7 @@ python312Packages.buildPythonApplication rec {
   propagatedBuildInputs = with python312Packages; [
     loca
     palace
-    pygame
+    pygame-ce
   ];
 
   doCheck = false; # there's no test
