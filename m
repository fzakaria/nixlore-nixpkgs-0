From: "Jeroen Simonetti" <jeroen@simonetti.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] routedns: 0.1.237 -> 1.0.1
Date: Sun, 08 Nov 2026 10:22:07 +0000
Message-ID: <584891.patch.6c050d8cf65a@nixpkgs.nixlore.dev>
In-Reply-To: <584891@nixpkgs.nixlore.dev>
References: <584891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584891/commits/6c050d8cf65a4f1e4a65e402816a7d5520add490
X-GitHub-Login: jsimonetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/folbricht/routedns/releases/tag/v1.0.1

Since 1.0.0 upstream no longer hardcodes the version in version.go and
expects it via ldflags; without it `routedns --version` reports
"(devel)".

New tests bind loopback sockets and fail with "operation not permitted"
in the darwin sandbox, so allow local networking.

Signed-off-by: Jeroen Simonetti <jeroen@simonetti.nl>
---
 pkgs/by-name/ro/routedns/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/routedns/package.nix b/pkgs/by-name/ro/routedns/package.nix
index 01180da3525b..85d24dfced3c 100644
--- a/pkgs/by-name/ro/routedns/package.nix
+++ b/pkgs/by-name/ro/routedns/package.nix
@@ -7,24 +7,27 @@
 
 buildGoModule (finalAttrs: {
   pname = "routedns";
-  version = "0.1.237";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "folbricht";
     repo = "routedns";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-X4N+7P8GwzhDQwjctmfenhMYprjzYxknSzEBRib22kw=";
+    hash = "sha256-hutpyaFdtHlBcADDAghnYl9IgQ986OTc1y6Tv+vcV+Y=";
   };
 
-  vendorHash = "sha256-w8rZue6/cc8wg40Ey+P216cQGhbCznjSsLi1G4YfRsI=";
+  vendorHash = "sha256-25UOMNZGUstFBhdx9/ROe42Pp/ReHiwFRZF4YlyzcZg=";
 
   subPackages = [ "./cmd/routedns" ];
 
   ldflags = [
     "-s"
     "-w"
+    "-X github.com/folbricht/routedns.BuildVersion=v${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
