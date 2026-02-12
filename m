From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-avahi-cname: add meta.passthru.tests
Date: Thu, 12 Feb 2026 05:50:43 +0000
Message-ID: <489685.patch.40fa93b802b7@nixpkgs.nixlore.dev>
In-Reply-To: <489685@nixpkgs.nixlore.dev>
References: <489685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489685/commits/40fa93b802b76119481b90dfe67908a6e80a414c
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-avahi-cname/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-avahi-cname/package.nix b/pkgs/by-name/go/go-avahi-cname/package.nix
index 1235102256ec..dcfbf2ef6e7b 100644
--- a/pkgs/by-name/go/go-avahi-cname/package.nix
+++ b/pkgs/by-name/go/go-avahi-cname/package.nix
@@ -3,6 +3,7 @@
   buildGo127Module,
   fetchFromGitHub,
   nix-update-script,
+  nixosTests,
 }:
 
 buildGo127Module (finalAttrs: {
@@ -30,7 +31,10 @@ buildGo127Module (finalAttrs: {
   # bind: operation not permitted
   __darwinAllowLocalNetworking = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = nixosTests.go-avahi-cname;
+  };
 
   meta = {
     description = "Lightweight mDNS publisher of subdomains for your machine";
