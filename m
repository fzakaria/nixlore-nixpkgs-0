From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] azurehound: set `__darwinAllowLocalNetworking`, unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:24 +0000
Message-ID: <581955.patch.9283c56048ea@nixpkgs.nixlore.dev>
In-Reply-To: <581955@nixpkgs.nixlore.dev>
References: <581955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581955/commits/9283c56048ea10a0651de4fcefbc7fbe0923490f
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurehound/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azurehound/package.nix b/pkgs/by-name/az/azurehound/package.nix
index fd08734e961d..9ce10aa7f2be 100644
--- a/pkgs/by-name/az/azurehound/package.nix
+++ b/pkgs/by-name/az/azurehound/package.nix
@@ -35,6 +35,8 @@ buildGo127Module (finalAttrs: {
 
   doInstallCheck = false;
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Azure Data Exporter for BloodHound";
     homepage = "https://github.com/SpecterOps/AzureHound";
@@ -42,6 +44,5 @@ buildGo127Module (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "azurehound";
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
