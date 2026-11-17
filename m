From: "Leonardo" <leonardo@leoflo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] heidisql: 12.20 -> 12.22, fix passthru.updateScript
Date: Tue, 17 Nov 2026 18:47:13 +0000
Message-ID: <589607.patch.216da8c943ea@nixpkgs.nixlore.dev>
In-Reply-To: <589607@nixpkgs.nixlore.dev>
References: <589607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589607/commits/216da8c943eab4ec1d5a87f06b6936176cd3fc18
X-GitHub-Login: le0flo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heidisql/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/he/heidisql/package.nix b/pkgs/by-name/he/heidisql/package.nix
index 7841f0f18f96..c2bafcbfd54f 100644
--- a/pkgs/by-name/he/heidisql/package.nix
+++ b/pkgs/by-name/he/heidisql/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation (
   in
   {
     pname = "heidisql";
-    version = "12.20";
+    version = "12.22";
 
     strictDeps = true;
     __structuredAttrs = true;
@@ -75,7 +75,7 @@ stdenv.mkDerivation (
       owner = "HeidiSQL";
       repo = "HeidiSQL";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-Ol5JPf1+R47+tennlFsCk/XExH3lQbtQ3dVsxaU6kpU=";
+      hash = "sha256-gc8RFN7dpTYDIDT9w9iGA2SJ3t6vzhjyPxsMjVwrDEs=";
     };
 
     nativeBuildInputs = [
@@ -140,8 +140,8 @@ stdenv.mkDerivation (
     ];
 
     passthru.updateScript = gitUpdater {
-      ignoredVersions = "[v0-9.]*-Windows$";
-      allowedVersions = "v[0-9]*.[0-9]*";
+      allowedVersions = "^[v0-9]*.[0-9]*$";
+      ignoredVersions = "^[v0-9]*.[0-9]*-Windows$";
       rev-prefix = "v";
     };
 
