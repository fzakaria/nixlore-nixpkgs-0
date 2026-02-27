From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vala-lint: Switch to tagged release
Date: Fri, 27 Feb 2026 19:01:42 +0000
Message-ID: <494909.patch.3ceae5bb77a9@nixpkgs.nixlore.dev>
In-Reply-To: <494909@nixpkgs.nixlore.dev>
References: <494909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494909/commits/3ceae5bb77a92b2a3439efe61fe2b202a6fded99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.1.0 points exectly to commit a1d1a7b so no change to src hash.
---
 pkgs/by-name/va/vala-lint/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/va/vala-lint/package.nix b/pkgs/by-name/va/vala-lint/package.nix
index cc8d84a97415..937013fe0edd 100644
--- a/pkgs/by-name/va/vala-lint/package.nix
+++ b/pkgs/by-name/va/vala-lint/package.nix
@@ -10,19 +10,19 @@
   pkg-config,
   vala,
   gettext,
-  wrapGAppsHook3,
-  unstableGitUpdater,
+  wrapGAppsNoGuiHook,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vala-lint";
-  version = "0-unstable-2025-08-03";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "vala-lang";
     repo = "vala-lint";
-    rev = "a1d1a7bc0f740920e592fd788a836c402fd9825c";
-    sha256 = "sha256-63T+wLdnGtVBxKkkkj7gJx0ebApam922Z+cmk2R7Ys0=";
+    rev = finalAttrs.version;
+    hash = "sha256-63T+wLdnGtVBxKkkkj7gJx0ebApam922Z+cmk2R7Ys0=";
   };
 
   nativeBuildInputs = [
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
     ninja
     pkg-config
     vala
-    wrapGAppsHook3
+    wrapGAppsNoGuiHook
   ];
 
   buildInputs = [
@@ -42,9 +42,7 @@ stdenv.mkDerivation {
   doCheck = true;
 
   passthru = {
-    updateScript = unstableGitUpdater {
-      url = "https://github.com/vala-lang/vala-lint.git";
-    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
@@ -59,4 +57,4 @@ stdenv.mkDerivation {
     teams = [ lib.teams.pantheon ];
     mainProgram = "io.elementary.vala-lint";
   };
-}
+})
