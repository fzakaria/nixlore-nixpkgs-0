From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dnsmonster: migrate to finalAttrs
Date: Fri, 16 Jan 2026 05:51:53 +0000
Message-ID: <480603.patch.0d4bf341cc8b@nixpkgs.nixlore.dev>
In-Reply-To: <480603@nixpkgs.nixlore.dev>
References: <480603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480603/commits/0d4bf341cc8b8649a2d279ff7822a4d25a66f61a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsmonster/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dn/dnsmonster/package.nix b/pkgs/by-name/dn/dnsmonster/package.nix
index 318f65b1f591..64c59922f958 100644
--- a/pkgs/by-name/dn/dnsmonster/package.nix
+++ b/pkgs/by-name/dn/dnsmonster/package.nix
@@ -6,14 +6,14 @@
   libpcap,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "dnsmonster";
   version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "mosajjal";
     repo = "dnsmonster";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-+GFkGUR3XKDgrxVAZ3MuPxGyI0oGROdhHKMBwMSvoBI=";
   };
 
@@ -24,16 +24,16 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=github.com/mosajjal/dnsmonster/util.releaseVersion=${version}"
+    "-X=github.com/mosajjal/dnsmonster/util.releaseVersion=${finalAttrs.version}"
   ];
 
   meta = {
     description = "Passive DNS Capture and Monitoring Toolkit";
     homepage = "https://github.com/mosajjal/dnsmonster";
-    changelog = "https://github.com/mosajjal/dnsmonster/releases/tag/${src.tag}";
+    changelog = "https://github.com/mosajjal/dnsmonster/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ fab ];
     broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "dnsmonster";
   };
-}
+})
