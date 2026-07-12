From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] flywheel-cli: clean up after `x86_64-darwin` drop
Date: Sun, 12 Jul 2026 20:02:36 +0000
Message-ID: <541168.patch.83c4d2915785@nixpkgs.nixlore.dev>
In-Reply-To: <541168@nixpkgs.nixlore.dev>
References: <541168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541168/commits/83c4d29157859c1d2fdcabc225ba4b996282f4f1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flywheel-cli/package.nix | 22 +++-------------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/fl/flywheel-cli/package.nix b/pkgs/by-name/fl/flywheel-cli/package.nix
index b134fa032be8..aab993c1f79b 100644
--- a/pkgs/by-name/fl/flywheel-cli/package.nix
+++ b/pkgs/by-name/fl/flywheel-cli/package.nix
@@ -5,29 +5,13 @@
   unzip,
 }:
 
-let
-  inherit (stdenv.hostPlatform) system;
-  throwSystem = throw "Unsupported system: ${system}";
-
-  os =
-    {
-      x86_64-linux = "linux";
-    }
-    .${system} or throwSystem;
-
-  sha256 =
-    {
-      x86_64-linux = "sha256-SxBjRd95hoh2zwX6IDnkZnTWVduQafPHvnWw8qTuM78=";
-    }
-    .${system} or throwSystem;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "flywheel-cli";
   version = "16.2.0";
 
   src = fetchurl {
-    url = "https://storage.googleapis.com/flywheel-dist/cli/${finalAttrs.version}/fw-${os}_amd64-${finalAttrs.version}.zip";
-    inherit sha256;
+    url = "https://storage.googleapis.com/flywheel-dist/cli/${finalAttrs.version}/fw-linux_amd64-${finalAttrs.version}.zip";
+    hash = "sha256-SxBjRd95hoh2zwX6IDnkZnTWVduQafPHvnWw8qTuM78=";
   };
 
   nativeBuildInputs = [ unzip ];
@@ -38,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    install -Dt $out/bin ./${os}_amd64/fw
+    install -Dt $out/bin ./linux_amd64/fw
     runHook postInstall
   '';
 
