From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] civetweb: apply patch for CVE-2025-55763
Date: Mon, 06 Oct 2025 15:48:14 +0000
Message-ID: <449178.patch.0e976d12b675@nixpkgs.nixlore.dev>
In-Reply-To: <449178@nixpkgs.nixlore.dev>
References: <449178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449178/commits/0e976d12b6751929b04a971d932d77047baf2115
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A public POC exists:
https://github.com/krispybyte/CVE-2025-55763

(cherry picked from commit 37bb134c12d92d1e7139c42dccdbd450ba8da11e)
---
 pkgs/by-name/ci/civetweb/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ci/civetweb/package.nix b/pkgs/by-name/ci/civetweb/package.nix
index 0527c970e037..e6442c3be189 100644
--- a/pkgs/by-name/ci/civetweb/package.nix
+++ b/pkgs/by-name/ci/civetweb/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
 }:
 
@@ -18,6 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./fix-pkg-config-files.patch
+    (fetchpatch {
+      name = "CVE-2025-55763.patch";
+      url = "https://github.com/civetweb/civetweb/commit/76e222bcb77ba8452e5da4e82ae6cecd499c25e0.patch";
+      hash = "sha256-gv2FR53SxmRCCTRjj17RhIjoHkgOz5ENs9oHmcfFmw8=";
+    })
   ];
 
   outputs = [
