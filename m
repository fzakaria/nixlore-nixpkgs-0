From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sendspin-go: 1.8.0 -> 1.8.2
Date: Sun, 15 Nov 2026 11:27:45 +0000
Message-ID: <588556.patch.727f529c6c74@nixpkgs.nixlore.dev>
In-Reply-To: <588556@nixpkgs.nixlore.dev>
References: <588556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588556/commits/727f529c6c74cc52100d7bbab190b3a8d59411e3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Sendspin/sendspin-go/blob/refs/tags/v1.8.2/CHANGELOG.md
---
 pkgs/by-name/se/sendspin-go/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/se/sendspin-go/package.nix b/pkgs/by-name/se/sendspin-go/package.nix
index f3259aed8a85..cdbd14f2a383 100644
--- a/pkgs/by-name/se/sendspin-go/package.nix
+++ b/pkgs/by-name/se/sendspin-go/package.nix
@@ -12,13 +12,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "sendspin-go";
-  version = "1.8.0";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "Sendspin";
     repo = "sendspin-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T0lOczyUi6YvlMqbrdAnWpFmTqJ7fVKm5yOeZueLwkg=";
+    hash = "sha256-CRo5OrcrB6ih07DcN7ofFOMb1FwzyxqFM9ksboxp+VI=";
   };
 
   __structuredAttrs = true;
@@ -39,12 +39,6 @@ buildGoModule (finalAttrs: {
 
   ldflags = [ "-s" ];
 
-  preCheck = ''
-    # Tests require network features that are not available in the sandbox
-    substituteInPlace pkg/discovery/mdns_test.go \
-      --replace-fail "TestGetLocalIPs" "Skip_TestGetLocalIPs"
-  '';
-
   meta = {
     description = "Sendspin server and client";
     homepage = "https://github.com/Sendspin/sendspin-go";
