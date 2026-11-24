From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bruno{,-cli}: 4.3.0 -> 4.4.0
Date: Tue, 24 Nov 2026 17:59:51 +0000
Message-ID: <592660.patch.3e63cec589b0@nixpkgs.nixlore.dev>
In-Reply-To: <592660@nixpkgs.nixlore.dev>
References: <592660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592660/commits/3e63cec589b0f82e434494ee340a78a208ee8e2d
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/usebruno/bruno/releases/tag/v4.4.0
---
 pkgs/by-name/br/bruno-cli/package.nix | 1 +
 pkgs/by-name/br/bruno/package.nix     | 7 ++++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
index c0441bdccf7d..abf50a8fb31c 100644
--- a/pkgs/by-name/br/bruno-cli/package.nix
+++ b/pkgs/by-name/br/bruno-cli/package.nix
@@ -63,6 +63,7 @@ buildNpmPackage {
     npm run build --workspace=packages/bruno-converters
     npm run build --workspace=packages/bruno-query
     npm run build --workspace=packages/bruno-filestore
+    npm run build --workspace=packages/bruno-io
     npm run build --workspace=packages/bruno-requests
 
     npm run sandbox:bundle-libraries --workspace=packages/bruno-js
diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index 71c691acccb2..fe5678178c0d 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -20,13 +20,13 @@
 
 buildNpmPackage rec {
   pname = "bruno";
-  version = "4.3.0";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "usebruno";
     repo = "bruno";
     tag = "v${version}";
-    hash = "sha256-VP7MrfmsH1A/p4Cik0T93+tENCAVYYCRPuPNxbNU/YA=";
+    hash = "sha256-YiQbP2pfHf0djA8IYk9JKljK2RKwLwT2UGiBNJCR9po=";
 
     postFetch = ''
       ${lib.getExe npm-lockfile-fix} $out/package-lock.json
@@ -34,7 +34,7 @@ buildNpmPackage rec {
   };
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-knLLTC6xAw1ycqYLYfNtnZsfTjRHuV6vAXc8JQ6u8HM=";
+  npmDepsHash = "sha256-y7Kl3unEauDRTA6HH8e3PsuSFXqo3v/3lYT+z/D/n30=";
   npmFlags = [ "--legacy-peer-deps" ];
 
   nativeBuildInputs = [
@@ -104,6 +104,7 @@ buildNpmPackage rec {
     npm run build --workspace=packages/bruno-app
     npm run build --workspace=packages/bruno-query
     npm run build --workspace=packages/bruno-filestore
+    npm run build --workspace=packages/bruno-io
     npm run build --workspace=packages/bruno-requests
     npm run build --workspace=packages/bruno-sqlite
 
