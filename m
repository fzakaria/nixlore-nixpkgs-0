From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/42] azurehound: set `__darwinAllowLocalNetworking`, unbreak on darwin
Date: Sat, 31 Oct 2026 23:28:49 +0000
Message-ID: <581583.patch.e93301d968c2@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/e93301d968c26faea32858a454fb015af64613b1
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurehound/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azurehound/package.nix b/pkgs/by-name/az/azurehound/package.nix
index fd08734e961d..d4a67ef0361c 100644
--- a/pkgs/by-name/az/azurehound/package.nix
+++ b/pkgs/by-name/az/azurehound/package.nix
@@ -35,6 +35,7 @@ buildGo127Module (finalAttrs: {
 
   doInstallCheck = false;
 
+  __darwinAllowLocalNetworking = true;
   meta = {
     description = "Azure Data Exporter for BloodHound";
     homepage = "https://github.com/SpecterOps/AzureHound";
@@ -42,6 +43,5 @@ buildGo127Module (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "azurehound";
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
