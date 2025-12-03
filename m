From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mlc: replace `fixupPhase` with `autoPatchelfHook`
Date: Wed, 03 Dec 2025 06:37:45 +0000
Message-ID: <467387.patch.62f1a57fcf64@nixpkgs.nixlore.dev>
In-Reply-To: <467387@nixpkgs.nixlore.dev>
References: <467387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467387/commits/62f1a57fcf646e67d5da53e64bbf47269fe3489a
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlc/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ml/mlc/package.nix b/pkgs/by-name/ml/mlc/package.nix
index b95dc687d22b..8756b2294664 100644
--- a/pkgs/by-name/ml/mlc/package.nix
+++ b/pkgs/by-name/ml/mlc/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  patchelf,
+  autoPatchelfHook,
 }:
 stdenv.mkDerivation rec {
   pname = "mlc";
@@ -19,11 +19,8 @@ stdenv.mkDerivation rec {
     install -Dm755 mlc $out/bin/mlc
   '';
 
-  nativeBuildInputs = [ patchelf ];
+  nativeBuildInputs = [ autoPatchelfHook ];
 
-  fixupPhase = ''
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/bin/mlc
-  '';
 
   meta = {
     homepage = "https://software.intel.com/content/www/us/en/develop/articles/intelr-memory-latency-checker.html";
