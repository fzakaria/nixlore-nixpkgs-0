From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adhammer: fix tests on darwin
Date: Sat, 07 Nov 2026 23:43:45 +0000
Message-ID: <584743.patch.42317f010ecd@nixpkgs.nixlore.dev>
In-Reply-To: <584743@nixpkgs.nixlore.dev>
References: <584743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584743/commits/42317f010ecd888123a9d1abc64963d1512af1b0
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adhammer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ad/adhammer/package.nix b/pkgs/by-name/ad/adhammer/package.nix
index a6b388451352..cf0be9feac8f 100644
--- a/pkgs/by-name/ad/adhammer/package.nix
+++ b/pkgs/by-name/ad/adhammer/package.nix
@@ -40,6 +40,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Active Directory security-assessment toolkit";
     homepage = "https://github.com/icedracon/adhammer";
