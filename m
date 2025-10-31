From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prefer-remote-fetch: fix fetchurl
Date: Fri, 31 Oct 2025 17:31:18 +0000
Message-ID: <457313.patch.331a06ce33ea@nixpkgs.nixlore.dev>
In-Reply-To: <457313@nixpkgs.nixlore.dev>
References: <457313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457313/commits/331a06ce33ea33b9d4de48d11e2113dcac216238
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 88e7bfaa7809..d2dbe1e8b2ae 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -8,9 +8,13 @@
   cacert ? null,
   rewriteURL,
   hashedMirrors,
+
+  # Used in `pkgs/build-support/prefer-remote-fetch/default.nix`
+  preferLocalBuild ? true,
 }:
 
 let
+  cpPreferLocalBuild = preferLocalBuild;
 
   mirrors = import ./mirrors.nix // {
     inherit hashedMirrors;
@@ -135,7 +139,7 @@ lib.extendMkDerivation {
       passthru ? { },
       # Doing the download on a remote machine just duplicates network
       # traffic, so don't do that by default
-      preferLocalBuild ? true,
+      preferLocalBuild ? cpPreferLocalBuild,
 
       # Additional packages needed as part of a fetch
       nativeBuildInputs ? [ ],
