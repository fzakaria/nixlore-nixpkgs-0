From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] paperless-ngx: add patch for GHSA-24x5-wp64-9fcc
Date: Thu, 15 Jan 2026 10:07:55 +0000
Message-ID: <480319.patch.38f6c71a1855@nixpkgs.nixlore.dev>
In-Reply-To: <480319@nixpkgs.nixlore.dev>
References: <480319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480319/commits/38f6c71a1855da7b8e4fd000e3b90d43e7034edb
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/paperless-ngx/paperless-ngx/security/advisories/GHSA-24x5-wp64-9fcc

Not-cherry-picked-because: version on stable too old for bump
---
 pkgs/by-name/pa/paperless-ngx/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 64c3d3c3615c..1aace6eff752 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchPypi,
+  fetchpatch,
   node-gyp,
   nodejs_20,
   nixosTests,
@@ -157,6 +158,14 @@ python.pkgs.buildPythonApplication rec {
 
   inherit version src;
 
+  patches = [
+    (fetchpatch {
+      name = "GHSA-24x5-wp64-9fcc.patch";
+      url = "https://github.com/paperless-ngx/paperless-ngx/commit/9bdbfd362f4a15f8de109ca959f04e3a7d8a39d0.patch";
+      hash = "sha256-1iiOeWKvBoHFLa1QySkXYTbX5CVF3VQDWno6A/SinCs=";
+    })
+  ];
+
   postPatch = ''
     # pytest-xdist with to many threads makes the tests flaky
     if (( $NIX_BUILD_CORES > 3)); then
