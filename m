From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttl: 0.24.1 -> 0.26.0
Date: Fri, 04 Dec 2026 21:12:18 +0000
Message-ID: <597661.patch.fac072ecb44a@nixpkgs.nixlore.dev>
In-Reply-To: <597661@nixpkgs.nixlore.dev>
References: <597661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597661/commits/fac072ecb44ab6b4507e014cdac0cf563c65901c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/lance0/ttl/releases/tag/v0.25.0
- https://github.com/lance0/ttl/releases/tag/v0.26.0

(cherry picked from commit 3ec8220a97be135ca6b94ffb698bd8e6d8998f31)
---
 pkgs/by-name/tt/ttl/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/ttl/package.nix b/pkgs/by-name/tt/ttl/package.nix
index 8831f0bedec2..cc8893e5a02e 100644
--- a/pkgs/by-name/tt/ttl/package.nix
+++ b/pkgs/by-name/tt/ttl/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   aws-lc,
+  cacert,
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
@@ -11,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ttl";
-  version = "0.24.1";
+  version = "0.26.0";
 
   src = fetchFromGitHub {
     owner = "lance0";
     repo = "ttl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8gvr0qQ14gjbOfBhgio1P0Xr6kW2rgDzik3Jv8iHAHs=";
+    hash = "sha256-j8KKCkL99VjoWQCV3C1I3ntSlhb3fh2XncnVcQSbH6c=";
   };
 
-  cargoHash = "sha256-Pu+BV+CfhH6LjuxYesdzyA+ttoFAdM0QkF/nyIHlLVw=";
+  cargoHash = "sha256-UV6CFxtnVbAKu0bbz0mZg8QxJqblJEp6ZnqKTj0qo7o=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -30,6 +31,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ aws-lc ];
 
+  checkInputs = [ cacert ];
+
   doInstallCheck = true;
 
   # opt ouf of default features to deselect the update-check feature
