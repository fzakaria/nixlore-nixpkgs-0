From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] unpackerr: modernize
Date: Sun, 11 Oct 2026 07:20:50 +0000
Message-ID: <572725.patch.682dc1997c9c@nixpkgs.nixlore.dev>
In-Reply-To: <572725@nixpkgs.nixlore.dev>
References: <572725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572725/commits/682dc1997c9c8a0926badc3f97b824cd35a34868
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unpackerr/package.nix | 32 +++++++++++++++++++--------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/un/unpackerr/package.nix b/pkgs/by-name/un/unpackerr/package.nix
index 0eb2e882ee70..c65f59c1d87b 100644
--- a/pkgs/by-name/un/unpackerr/package.nix
+++ b/pkgs/by-name/un/unpackerr/package.nix
@@ -1,7 +1,10 @@
 {
   lib,
-  fetchFromGitHub,
   buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -11,25 +14,36 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Unpackerr";
     repo = "unpackerr";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-npq0CXsaWaFa6RazQXRKVaqTyK87VhzaF/hd/d952Po=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-npq0CXsaWaFa6RazQXRKVaqTyK87VhzaF/hd/d952Po=";
   };
 
   vendorHash = "sha256-v0ml1dTIhf79mhlyTrPNhIfg1Yhao27eP0pnI95OvaU=";
 
+  excludedPackages = [ "init/config" ];
+
   ldflags = [
     "-s"
-    "-w"
-    "-X golift.io/version.Branch=main"
+    "-X 'golift.io/version.Branch=${finalAttrs.version} [nixpkgs]'"
+    "-X golift.io/version.BuildUser=nixpkgs"
     "-X golift.io/version.Version=${finalAttrs.version}"
-    "-X golift.io/version.Revision=v${finalAttrs.version}"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    tests = { inherit (nixosTests) unpackerr; };
+    updateScript = nix-update-script { };
+  };
+
   meta = {
-    description = "Extracts downloads for Radarr, Sonarr, Lidarr - Deletes extracted files after import";
-    homepage = "https://unpackerr.zip/";
-    maintainers = with lib.maintainers; [ connor-grady ];
+    description = "Extracts downloads so Radarr, Sonarr, Lidarr or Readarr may import them";
+    homepage = "https://unpackerr.zip";
+    changelog = "https://github.com/Unpackerr/unpackerr/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    maintainers = with lib.maintainers; [ connor-grady ];
     mainProgram = "unpackerr";
   };
 })
