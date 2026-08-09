From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sing-box: 1.13.16 -> 1.13.18
Date: Sun, 09 Aug 2026 09:57:47 +0000
Message-ID: <550727.patch.ccdbd5b50807@nixpkgs.nixlore.dev>
In-Reply-To: <550727@nixpkgs.nixlore.dev>
References: <550727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550727/commits/ccdbd5b50807aabe826266481ec8be192d3ff2c5
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sing-box/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
index 638b85e58b4d..8f54ec128649 100644
--- a/pkgs/by-name/si/sing-box/package.nix
+++ b/pkgs/by-name/si/sing-box/package.nix
@@ -18,7 +18,8 @@ assert lib.assertMsg (
 ) "Dynamic linking to cronet-go is only available on Linux.";
 buildGoModule (finalAttrs: {
   pname = "sing-box";
-  version = "1.13.16";
+  # NOTE: also update cronet-go
+  version = "1.13.18";
 
   __structuredAttrs = true;
 
@@ -27,10 +28,10 @@ buildGoModule (finalAttrs: {
     owner = "SagerNet";
     repo = "sing-box";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GAIU0SRvxU92E40zCkMsiSPuIEIUZM5vORN2u2XIhqs=";
+    hash = "sha256-OsztNxrONCkyE0kxJFB0Ni61FW9cRJLAcpNia5WWhNo=";
   };
 
-  vendorHash = "sha256-ZUEpYfgb/iflImVCdLIgUzfp4QY9ho1gYkIAJV1tXrg=";
+  vendorHash = "sha256-70cAuzVZY1F++xjoS+ZbWno7Y4uzi7FHIc2RFXFhMw0=";
 
   tags = [
     "with_gvisor"
@@ -85,6 +86,9 @@ buildGoModule (finalAttrs: {
     popd
   '';
 
+  # no tests
+  doCheck = false;
+
   postInstall = ''
     installShellCompletion release/completions/sing-box.{bash,fish,zsh}
 
