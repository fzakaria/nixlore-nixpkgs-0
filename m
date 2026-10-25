From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep-base: use cacert bundle instead of vendored CA file
Date: Sun, 25 Oct 2026 01:38:21 +0000
Message-ID: <578593.patch.e571ada92bbb@nixpkgs.nixlore.dev>
In-Reply-To: <578593@nixpkgs.nixlore.dev>
References: <578593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578593/commits/e571ada92bbbc97c58a93922f6c9367e9a31d98b
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
---
 pkgs/by-name/gn/gnustep-base/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gn/gnustep-base/package.nix b/pkgs/by-name/gn/gnustep-base/package.nix
index 9242278746be..b407e882ea28 100644
--- a/pkgs/by-name/gn/gnustep-base/package.nix
+++ b/pkgs/by-name/gn/gnustep-base/package.nix
@@ -6,6 +6,7 @@
   aspell,
   audiofile,
   binutils-unwrapped,
+  cacert,
   cups,
   giflib,
   gmp,
@@ -94,6 +95,12 @@ clangStdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  postInstall = ''
+    bundle=$lib/lib/GNUstep/Libraries/gnustep-base/Versions/${lib.versions.majorMinor finalAttrs.version}/Resources/GSTLS/ca-certificates.crt
+    rm $bundle
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $bundle
+  '';
+
   meta = {
     changelog = "https://github.com/gnustep/libs-base/releases/tag/base-${
       builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
