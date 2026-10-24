From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.blastdns: disable tests on darwin
Date: Sat, 24 Oct 2026 22:50:28 +0000
Message-ID: <578555.patch.2abf32248779@nixpkgs.nixlore.dev>
In-Reply-To: <578555@nixpkgs.nixlore.dev>
References: <578555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578555/commits/2abf32248779753423660c8296b80deabd46cd8f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blastdns/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/blastdns/default.nix b/pkgs/development/python-modules/blastdns/default.nix
index efb67d211eb6..64c855ed2313 100644
--- a/pkgs/development/python-modules/blastdns/default.nix
+++ b/pkgs/development/python-modules/blastdns/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   cargo,
   fetchFromGitHub,
@@ -61,6 +62,9 @@ buildPythonPackage (finalAttrs: {
     "tests"
   ];
 
+  # Copying of the tests doesn't work on darwin
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   disabledTests = [
     # Tests requires host system DNS config files that are absent in sandboxed builds
     "test_client_resolve"
