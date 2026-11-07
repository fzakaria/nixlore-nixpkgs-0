From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tap-plugins: 0-unstable-2020-12-09 -> 0-unstable-2023-07-14, fix repo, modernize
Date: Sat, 07 Nov 2026 17:04:42 +0000
Message-ID: <584577.patch.1bfa3f51b059@nixpkgs.nixlore.dev>
In-Reply-To: <584577@nixpkgs.nixlore.dev>
References: <584577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584577/commits/1bfa3f51b059546e3a1ef1ef430b1abf54cf098c
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tap-plugins/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ta/tap-plugins/package.nix b/pkgs/by-name/ta/tap-plugins/package.nix
index 2a2b3fa79d37..14cec5001d85 100644
--- a/pkgs/by-name/ta/tap-plugins/package.nix
+++ b/pkgs/by-name/ta/tap-plugins/package.nix
@@ -1,19 +1,21 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchgit,
   ladspa-sdk,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tap-plugins";
-  version = "0-unstable-2020-12-09";
+  version = "0-unstable-2023-07-14";
 
-  src = fetchFromGitHub {
-    owner = "tomscii";
-    repo = "tap-plugins";
-    rev = "5d882799f37dffe37fc73451f2c5b4fb24316f3b";
-    hash = "sha256-bwybMxIAbOzPr43QGshjbnRK5GdziGiYDsTutZdSj4s=";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchgit {
+    url = "https://git.hq.sig7.se/tap-plugins.git";
+    rev = "85640223047d49a305e90ba1b92303eb066ba474";
+    hash = "sha256-179ztvsmxJiKXJ1QCYHCqCv3R1XWLcvVlUXyqaZYb2o=";
   };
 
   buildInputs = [
