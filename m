From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigsum: 0.14.1 -> 1.0.0
Date: Fri, 30 Oct 2026 11:30:47 +0000
Message-ID: <580942.patch.544b00d26c83@nixpkgs.nixlore.dev>
In-Reply-To: <580942@nixpkgs.nixlore.dev>
References: <580942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580942/commits/544b00d26c8328a02de2cc97b635e1de2d5edf0a
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.glasklar.is/sigsum/core/sigsum-go/-/blob/v1.0.0/NEWS
Diff: https://git.glasklar.is/sigsum/core/sigsum-go/-/compare/v0.14.1...v1.0.0
---
 pkgs/by-name/si/sigsum/package.nix | 27 +++++----------------------
 1 file changed, 5 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/si/sigsum/package.nix b/pkgs/by-name/si/sigsum/package.nix
index 3e5a9e20ff92..6e499c6e13cb 100644
--- a/pkgs/by-name/si/sigsum/package.nix
+++ b/pkgs/by-name/si/sigsum/package.nix
@@ -1,15 +1,14 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitLab,
-  fetchpatch2,
   versionCheckHook,
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "sigsum";
-  version = "0.14.1";
+  version = "1.0.0";
 
   src = fetchFromGitLab {
     domain = "git.glasklar.is";
@@ -17,31 +16,15 @@ buildGoModule (finalAttrs: {
     owner = "core";
     repo = "sigsum-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZiU5eEI2pKknpjc3HU9EqQu6u1ZD/N7sOD0DyTma0/g=";
+    hash = "sha256-fmjYDhFchKCYND8h3rNlAg9CyN/rqzWcDXWPW6+Gak4=";
   };
 
-  # FIXME: remove in next release
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/sigsum/sigsum-go/commit/f96375480607612154814e0442b3428696cf35f5.patch?full_index=1";
-      hash = "sha256-MR151ZVfrYniyDGzVonLNKcBAHEflAgjULBfp+vhFvg=";
-    })
-    (fetchpatch2 {
-      url = "https://github.com/sigsum/sigsum-go/commit/bbf212c19dfc9af66f102f3932381e9476428966.patch?full_index=1";
-      hash = "sha256-fPMIdcH22hVMKiARPQSJ3W/1q74LuALbaf9B5TtzD/o=";
-    })
-    (fetchpatch2 {
-      url = "https://github.com/sigsum/sigsum-go/commit/5e7b309d82a34d60872441573eb843c343bc43ba.patch?full_index=1";
-      hash = "sha256-yvKkeJxaGi353X+zlrbpLiYj/q34cuGcuVWn1ghab1s=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace internal/version/version.go \
       --replace-fail "info.Main.Version" '"${finalAttrs.version}"'
   '';
 
-  vendorHash = "sha256-BaN9NslTvVyIp1Gi0N3UKdTXCd5opdL6Fb0AVoy9diM=";
+  vendorHash = "sha256-f3vuVsGyHMjcUUAqoor6ue0axs4FkiMZcuPiwX3DpFI=";
 
   ldflags = [
     "-s"
