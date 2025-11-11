From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] efibooteditor: enable tests
Date: Tue, 11 Nov 2025 19:01:53 +0000
Message-ID: <460740.patch.82c689f134a4@nixpkgs.nixlore.dev>
In-Reply-To: <460740@nixpkgs.nixlore.dev>
References: <460740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460740/commits/82c689f134a42da6292f12eb157daca99ab44fad
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ef/efibooteditor/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ef/efibooteditor/package.nix b/pkgs/by-name/ef/efibooteditor/package.nix
index a42b721bd49e..80e0ea1a9d0a 100644
--- a/pkgs/by-name/ef/efibooteditor/package.nix
+++ b/pkgs/by-name/ef/efibooteditor/package.nix
@@ -39,7 +39,11 @@ stdenv.mkDerivation (finalAttrs: {
         'sh -c "pkexec env DISPLAY=$DISPLAY XAUTHORITY=$XAUTHORITY efibooteditor"'
   '';
 
-  env.BUILD_VERSION = "v${finalAttrs.version}";
+  env = {
+    LANG = "C.UTF8";
+    BUILD_VERSION = "v${finalAttrs.version}";
+  };
+
   cmakeBuildType = "MinSizeRel";
   cmakeFlags = [ "-DQT_VERSION_MAJOR=6" ];
 
@@ -47,6 +51,15 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 $src/LICENSE.txt $out/share/licenses/efibooteditor/LICENSE
   '';
 
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    ctest --output-on-failure
+
+    runHook postCheck
+  '';
+
   meta = {
     description = "Boot Editor for (U)EFI based systems";
     homepage = "https://github.com/Neverous/efibooteditor";
