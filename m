From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] prettier{,-unwrapped}: enable __structuredAttrs and strictDeps
Date: Tue, 25 Aug 2026 03:15:07 +0000
Message-ID: <556296.patch.59976f9796ff@nixpkgs.nixlore.dev>
In-Reply-To: <556296@nixpkgs.nixlore.dev>
References: <556296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556296/commits/59976f9796ff46b49cb71de70ec354c2ad7c5597
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier-unwrapped/package.nix | 6 ++++++
 pkgs/by-name/pr/prettier/package.nix           | 3 +++
 2 files changed, 9 insertions(+)

diff --git a/pkgs/by-name/pr/prettier-unwrapped/package.nix b/pkgs/by-name/pr/prettier-unwrapped/package.nix
index 895f63aaa0e3..e48dc0284951 100644
--- a/pkgs/by-name/pr/prettier-unwrapped/package.nix
+++ b/pkgs/by-name/pr/prettier-unwrapped/package.nix
@@ -20,6 +20,9 @@ let
     pname = "binding-wasm32-wasi";
     version = "0.139.0";
 
+    __structuredAttrs = true;
+    strictDeps = true;
+
     src = fetchurl {
       url = "https://registry.npmjs.org/@oxc-parser/${finalAttrs.pname}/-/${finalAttrs.pname}-${finalAttrs.version}.tgz";
       sha256 = "sha256-mQYWVK52hHi3gsXKpPxK7liQEg16wxKjY2hjkX9NPZE=";
@@ -76,6 +79,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "prettier-unwrapped";
   version = "3.9.6";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "prettier";
     repo = "prettier";
diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index c8bd8248f623..71f614e9c485 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -70,6 +70,9 @@ symlinkJoin {
   pname = "prettier";
   inherit (prettier-unwrapped) version;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   paths = [
     prettier-unwrapped
   ];
