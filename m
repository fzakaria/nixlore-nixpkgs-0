From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflared: 2026.10.7 -> 2026.11.1, use tmp dir hook
Date: Thu, 19 Nov 2026 01:03:30 +0000
Message-ID: <590187.patch.de56f2b41049@nixpkgs.nixlore.dev>
In-Reply-To: <590187@nixpkgs.nixlore.dev>
References: <590187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590187/commits/de56f2b410490ea96b2d5c496b1a74631eb24598
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cloudflare/cloudflared/releases/tag/2026.11.1
Diff: https://github.com/cloudflare/cloudflared/compare/2026.10.7...2026.11.1

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/cl/cloudflared/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflared/package.nix b/pkgs/by-name/cl/cloudflared/package.nix
index 0feba12153c3..42fba47b03ab 100644
--- a/pkgs/by-name/cl/cloudflared/package.nix
+++ b/pkgs/by-name/cl/cloudflared/package.nix
@@ -1,24 +1,25 @@
 {
   lib,
   stdenv,
-  buildGo127Module,
+  buildGoModule,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
   callPackage,
   gitUpdater,
 }:
 
-buildGo127Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "cloudflared";
-  version = "2026.10.7";
+  version = "2026.11.1";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "cloudflared";
     tag = finalAttrs.version;
-    hash = "sha256-qyGcPCYaa4UT8ws5sUW+SXCp8QWbVniB4QFR8gGE0ds=";
+    hash = "sha256-8QtcFT7H+pNrphkp0dM6RnVahLiOlvLv5A8C4jowdJQ=";
   };
 
-  vendorHash = "sha256-ah+kI+bWIZqsi9U+AJtWME9rfjTr6QpiLQy0RXNlDzc=";
+  vendorHash = "sha256-F6uCv7vxiRx7AZRqK37b4QG++JnEMez6yhM1qjipxdQ=";
 
   ldflags = [
     "-s"
@@ -27,10 +28,10 @@ buildGo127Module (finalAttrs: {
     "-X github.com/cloudflare/cloudflared/cmd/cloudflared/updater.BuiltForPackageManager=nixpkgs"
   ];
 
-  preCheck = ''
-    # Workaround for: sshgen_test.go:74: mkdir /homeless-shelter/.cloudflared: no such file or directory
-    export HOME="$(mktemp -d)"
+  # Workaround for: sshgen_test.go:74: mkdir /homeless-shelter/.cloudflared: no such file or directory
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
+  preCheck = ''
     # Workaround for: origin_icmp_proxy_test.go:46:
     #   cannot create ICMPv4 proxy: socket: permission denied nor ICMPv6 proxy: socket: permission denied
     substituteInPlace "ingress/origin_icmp_proxy_test.go" \
