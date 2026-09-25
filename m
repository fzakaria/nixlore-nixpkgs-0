From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpfilter: 0.6.0 -> 0.7.0
Date: Fri, 25 Sep 2026 05:42:26 +0000
Message-ID: <566719.patch.50b89c3dbfdb@nixpkgs.nixlore.dev>
In-Reply-To: <566719@nixpkgs.nixlore.dev>
References: <566719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566719/commits/50b89c3dbfdb17d066c0129f36ea906b01e6c32f
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/facebook/bpfilter/releases/tag/v0.7.0

The daemon was removed in this release, thus the systemd service along
with it.
---
 pkgs/by-name/bp/bpfilter/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bp/bpfilter/package.nix b/pkgs/by-name/bp/bpfilter/package.nix
index 4abd3bbec446..6f360c557dfa 100644
--- a/pkgs/by-name/bp/bpfilter/package.nix
+++ b/pkgs/by-name/bp/bpfilter/package.nix
@@ -6,7 +6,6 @@
   doxygen,
   fetchFromGitHub,
   flex,
-  gitMinimal,
   lcov,
   lib,
   libbpf,
@@ -21,13 +20,13 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "bpfilter";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "bpfilter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mlJQIvOWF8WL4pX8KTKM1ddEFva+dvj5m2S3sWQJsKE=";
+    hash = "sha256-7WEPyfaB7WRlSrlgqbt/T/2H62mN+o/5Fm80Z0C0ztk=";
   };
 
   nativeBuildInputs = [
@@ -66,8 +65,6 @@ clangStdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "zerocallusedregs" ];
 
   preFixup = ''
-    substituteInPlace $out/lib/systemd/system/bpfilter.service --replace-fail /usr/sbin/bpfilter $out/bin/bpfilter
-
     # workaround for https://github.com/NixOS/nixpkgs/issues/144170
     substituteInPlace $lib/lib/pkgconfig/bpfilter.pc --replace-fail \''${prefix}/ ""
   '';
