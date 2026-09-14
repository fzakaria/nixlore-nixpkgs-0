From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mox: 0.0.15 -> 0.0.17
Date: Mon, 14 Sep 2026 08:43:55 +0000
Message-ID: <563135.patch.c089626ca010@nixpkgs.nixlore.dev>
In-Reply-To: <563135@nixpkgs.nixlore.dev>
References: <563135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563135/commits/c089626ca010ce75a4ed4a791039c20df6733157
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mox/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mox/package.nix b/pkgs/by-name/mo/mox/package.nix
index fe69e21852f5..d4ba9c37b885 100644
--- a/pkgs/by-name/mo/mox/package.nix
+++ b/pkgs/by-name/mo/mox/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mox";
-  version = "0.0.15";
+  version = "0.0.17";
 
   src = fetchFromGitHub {
     owner = "mjl-";
     repo = "mox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-apIV+nClXTUbmCssnvgG9UwpTNTHTe6FgLCxp14/s0A=";
+    hash = "sha256-9zStO4bxiPUtL7e6h1Z/yDDALgYcIGI0CGoOQUok8Vc=";
   };
 
   # set the version during buildtime
@@ -28,12 +28,15 @@ buildGoModule (finalAttrs: {
     "-X github.com/mjl-/mox/moxvar.VersionBare=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Modern full-featured open source secure mail server for low-maintenance self-hosted email";
     mainProgram = "mox";
     homepage = "https://github.com/mjl-/mox";
+    changelog = "https://updates.xmox.nl/changelog";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       kotatsuyaki
