From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matomo: 5.4.0 -> 5.5.1
Date: Mon, 20 Oct 2025 21:17:04 +0000
Message-ID: <453999.patch.3eca6bf120f3@nixpkgs.nixlore.dev>
In-Reply-To: <453999@nixpkgs.nixlore.dev>
References: <453999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453999/commits/3eca6bf120f315b1971142d3130241c117707146
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://matomo.org/changelog/matomo-5-5-0/
https://matomo.org/changelog/matomo-5-5-1/
---
 pkgs/by-name/ma/matomo/change-path-geoip2-5.x.patch | 2 +-
 pkgs/by-name/ma/matomo/package.nix                  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matomo/change-path-geoip2-5.x.patch b/pkgs/by-name/ma/matomo/change-path-geoip2-5.x.patch
index 601e0815cb6e..50847feaf2de 100644
--- a/pkgs/by-name/ma/matomo/change-path-geoip2-5.x.patch
+++ b/pkgs/by-name/ma/matomo/change-path-geoip2-5.x.patch
@@ -6,5 +6,5 @@
  return [
 -    'path.geoip2' => Piwik\DI::string('{path.root}/misc/'),
 +    'path.geoip2' => PIWIK_USER_PATH . '/misc/',
-     'geopip2.ispEnabled' => true
+     'geopip2.ispEnabled' => true,
  ];
diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index 53c7fcc46ff4..8887491f8e78 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "matomo";
-  version = "5.4.0";
+  version = "5.5.1";
 
   src = fetchurl {
     url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-PRZYqJBebDsjeT9WBArRX3GKFbW5TtejV2FOo8jjaMU=";
+    hash = "sha256-aL2mz7qyDT43Ez2BFzrdPyQX9/m3FUfz7copwa7u/zs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
