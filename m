From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/42] dnsmonster: set `__darwinAllowLocalNetworking`, unbreak on darwin
Date: Sat, 31 Oct 2026 23:29:00 +0000
Message-ID: <581583.patch.901cac8b38d3@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/901cac8b38d3c1e29c7e9862663a6fbb17e6606c
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsmonster/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/dn/dnsmonster/package.nix b/pkgs/by-name/dn/dnsmonster/package.nix
index 399198bb86fd..ecaa91b0f2a0 100644
--- a/pkgs/by-name/dn/dnsmonster/package.nix
+++ b/pkgs/by-name/dn/dnsmonster/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   fetchFromGitHub,
   libpcap,
@@ -35,13 +34,13 @@ buildGoModule (finalAttrs: {
     "-X=github.com/mosajjal/dnsmonster/util.releaseVersion=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
   meta = {
     description = "Passive DNS Capture and Monitoring Toolkit";
     homepage = "https://github.com/FenkoHQ/dnsmonster";
     changelog = "https://github.com/FenkoHQ/dnsmonster/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ fab ];
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "dnsmonster";
   };
 })
