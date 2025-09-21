From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-broker: fix test-sockopt on kernel 6.16+
Date: Sun, 21 Sep 2025 15:47:14 +0000
Message-ID: <445001.patch.5e2124485481@nixpkgs.nixlore.dev>
In-Reply-To: <445001@nixpkgs.nixlore.dev>
References: <445001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445001/commits/5e212448548152dfeeded09258fd192f124c6ede
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #439331

backports https://github.com/bus1/dbus-broker/pull/409 to resolve:
- test_peerpidfd_client: Assertion `false && "r == SOCKOPT_E_REAPED"' failed.
- wait_and_verify: Assertion `false && "WIFEXITED(status)"' failed.

(cherry picked from commit 2cab5b2faa3952a387950aac2a7e75a599712fc5)
---
 pkgs/by-name/db/dbus-broker/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/db/dbus-broker/package.nix b/pkgs/by-name/db/dbus-broker/package.nix
index 510810f90e28..e7a2022b44d8 100644
--- a/pkgs/by-name/db/dbus-broker/package.nix
+++ b/pkgs/by-name/db/dbus-broker/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   docutils,
   meson,
   ninja,
@@ -117,6 +118,11 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./paths.patch
     ./disable-test.patch
+    (fetchpatch {
+      name = "backport-test-sockopt-6.16-fix.patch";
+      url = "https://github.com/bus1/dbus-broker/commit/fd5c6e191bffcf5b3e6c9abb8b0b03479accc04b.patch";
+      hash = "sha256-+QgZzm/qRnVSr0wDNw9Np3LRreRKl6CQXJextLPy6fc=";
+    })
   ];
 
   nativeBuildInputs = [
