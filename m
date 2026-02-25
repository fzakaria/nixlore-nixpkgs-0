From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yt-dlp: exclude secretstorage dependency on Darwin
Date: Wed, 25 Feb 2026 08:30:47 +0000
Message-ID: <493943.patch.b53b848bce00@nixpkgs.nixlore.dev>
In-Reply-To: <493943@nixpkgs.nixlore.dev>
References: <493943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493943/commits/b53b848bce00e8f27769d9f5cee29691098a9492
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

secretstorage is used as an optional dependency to decrypt cookies from
browsers that use the D-Bus Secret Service, such as Chromium on Linux.
Exclude secretstorage by default on Darwin as it not needed to decrypt
browser cookies. This also avoids bringing in various D-Bus dependencies
which are currently broken on Darwin (see #493775).
---
 pkgs/by-name/yt/yt-dlp/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index a0fc4b4227b5..768b0b6df558 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenvNoCC,
   python3Packages,
   atomicparsley,
   deno,
@@ -13,6 +14,7 @@
   javascriptSupport ? true,
   rtmpSupport ? true,
   withAlias ? false, # Provides bin/youtube-dl for backcompat
+  withSecretStorage ? !stdenvNoCC.hostPlatform.isDarwin,
   nix-update-script,
 }:
 
@@ -51,7 +53,10 @@ python3Packages.buildPythonApplication rec {
   ];
 
   # expose optional-dependencies, but provide all features
-  dependencies = lib.concatAttrValues optional-dependencies;
+  dependencies =
+    optional-dependencies.default
+    ++ optional-dependencies.curl-cffi
+    ++ lib.optionals withSecretStorage optional-dependencies.secretstorage;
 
   optional-dependencies = {
     default = with python3Packages; [
