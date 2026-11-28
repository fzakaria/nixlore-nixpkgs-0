From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rasdaemon: 1.0.0 -> 1.0.1
Date: Sat, 28 Nov 2026 23:40:44 +0000
Message-ID: <594787.patch.24df0327816d@nixpkgs.nixlore.dev>
In-Reply-To: <594787@nixpkgs.nixlore.dev>
References: <594787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594787/commits/24df0327816d564a7f96f524b82cea25367c9725
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mchehab/rasdaemon/compare/v1.0.0...v1.0.1

Changelog: https://github.com/mchehab/rasdaemon/releases/tag/v1.0.1
---
 pkgs/by-name/ra/rasdaemon/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/rasdaemon/package.nix b/pkgs/by-name/ra/rasdaemon/package.nix
index aea919dbe368..03123b9cfd92 100644
--- a/pkgs/by-name/ra/rasdaemon/package.nix
+++ b/pkgs/by-name/ra/rasdaemon/package.nix
@@ -16,13 +16,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "rasdaemon";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "mchehab";
     repo = "rasdaemon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fSrGE6Y21+yGb8pYid+As3YHJ3g3820UmFU9rnxj5WU=";
+    hash = "sha256-vRzn7PKmXXHKLpwaqlgwzZ+iE6s3+RacUAhzGFJoLaw=";
   };
 
   __structuredAttrs = true;
@@ -73,8 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   postInstall = ''
-    # remove incorrectly installed meson file
-    rm $out/etc/ras/dimm_labels.d/meson.build
     install -Dm 0755 ../contrib/edac-fake-inject $inject/bin/edac-fake-inject
     install -Dm 0755 ../contrib/edac-tests $inject/bin/edac-tests
   '';
