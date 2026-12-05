From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swtpm: enable strictDeps, enable structuredAttrs
Date: Sat, 05 Dec 2026 16:21:11 +0000
Message-ID: <597998.patch.a9df409911d3@nixpkgs.nixlore.dev>
In-Reply-To: <597998@nixpkgs.nixlore.dev>
References: <597998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597998/commits/a9df409911d323e9554fd27e337e342200887ec0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swtpm/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sw/swtpm/package.nix b/pkgs/by-name/sw/swtpm/package.nix
index 6fce8b666fb0..054b7860d3d2 100644
--- a/pkgs/by-name/sw/swtpm/package.nix
+++ b/pkgs/by-name/sw/swtpm/package.nix
@@ -10,6 +10,7 @@
   fuse3,
   glib,
   libseccomp,
+  bashNonInteractive,
   json-glib,
   libtpms,
   unixtools,
@@ -69,8 +70,13 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     fuse3
     libseccomp
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) [
+    bashNonInteractive
   ];
 
+  strictDeps = true;
+
   configureFlags = [
     "--localstatedir=/var"
     "--with-gnutls"
@@ -114,6 +120,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = { inherit (nixosTests) systemd-cryptenroll; };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Libtpms-based TPM emulator";
     homepage = "https://github.com/stefanberger/swtpm";
