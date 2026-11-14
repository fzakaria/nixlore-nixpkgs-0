From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rita: 4.8.1 -> 5.1.2
Date: Sat, 14 Nov 2026 21:20:51 +0000
Message-ID: <588353.patch.783a65aef51b@nixpkgs.nixlore.dev>
In-Reply-To: <588353@nixpkgs.nixlore.dev>
References: <588353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588353/commits/783a65aef51bd276495fceb1083a68e7df2941a3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rita/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ri/rita/package.nix b/pkgs/by-name/ri/rita/package.nix
index 02ea94e91c40..0f28776d1468 100644
--- a/pkgs/by-name/ri/rita/package.nix
+++ b/pkgs/by-name/ri/rita/package.nix
@@ -6,24 +6,25 @@
 
 buildGoModule (finalAttrs: {
   pname = "rita";
-  version = "4.8.1";
+  version = "5.1.2";
 
   src = fetchFromGitHub {
     owner = "activecm";
     repo = "rita";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-By0JvQ4LTm+NEnRMadE1x2PiiYqnJQCsF3Fy+gHulXs=";
+    hash = "sha256-BGVq3JxHOGSMXEK3DoVRDNlWZ4yaf7Qjh/QRECmTFq0=";
   };
 
-  vendorHash = "sha256-KyC7VPgWlgKD6KWWRo3hFQHl2HjTub+VSMtJCpYE6Zk=";
+  vendorHash = "sha256-7QjrQHkyEYX1WkSuK3u0JVVVeYlAXalXnCsI3rZcJr4=";
 
   ldflags = [
     "-s"
-    "-w"
-    "-X=github.com/activecm/rita/config.Version=${finalAttrs.version}"
-    "-X=github.com/activecm/rita/config.ExactVersion=${finalAttrs.version}"
+    "-X=github.com/activecm/rita/v5/config.Version=${finalAttrs.version}"
   ];
 
+  # Almost all tests require a live ClickHouse container via Docker
+  doCheck = false;
+
   meta = {
     description = "Framework for detecting command and control communication through network traffic analysis";
     homepage = "https://github.com/activecm/rita";
