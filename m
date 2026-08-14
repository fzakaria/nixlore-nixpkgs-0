From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scion-apps: unstable-2025-03-12 -> 0.6.0-unstable-2026-06-04
Date: Fri, 14 Aug 2026 18:57:40 +0000
Message-ID: <552735.patch.65c1a92497e2@nixpkgs.nixlore.dev>
In-Reply-To: <552735@nixpkgs.nixlore.dev>
References: <552735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552735/commits/65c1a92497e249a543a0ff56f9604947449a9fb0
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Drop stale patch patch¹ for sandboxed macOS build
- Add passthru.updateScript
- Set __structuredAttrs
- Drop spurious flag (-w, implied by -s)²

Ref: https://github.com/ngi-nix/projects/issues/73

This work is done as part of Summer of Nix 2026.

¹: The vendored files it applied to were removed in
https://github.com/netsec-ethz/scion-apps/commit/87c1131d51acdbe0e94c2e8da0b4083c0f06b862
²: https://github.com/NixOS/nixpkgs/issues/346380

Co-authored-by: StepBroBD <ysun@duck.com>
---
 .../sc/scion-apps/darwin-sandbox-fix.patch    | 20 -------------------
 pkgs/by-name/sc/scion-apps/package.nix        | 19 ++++++++----------
 2 files changed, 8 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/sc/scion-apps/darwin-sandbox-fix.patch

diff --git a/pkgs/by-name/sc/scion-apps/darwin-sandbox-fix.patch b/pkgs/by-name/sc/scion-apps/darwin-sandbox-fix.patch
deleted file mode 100644
index b390d492467c..000000000000
--- a/pkgs/by-name/sc/scion-apps/darwin-sandbox-fix.patch
+++ /dev/null
@@ -1,20 +0,0 @@
---- vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go
-+++ vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go
-@@ -696,7 +696,7 @@ func init() {
- 	// Load protocols
- 	data, err := ioutil.ReadFile("/etc/protocols")
- 	if err != nil {
--		if !os.IsNotExist(err) {
-+		if !os.IsNotExist(err) && !os.IsPermission(err) {
- 			panic(err)
- 		}
- 
-@@ -732,7 +732,7 @@ func init() {
- 	// Load services
- 	data, err = ioutil.ReadFile("/etc/services")
- 	if err != nil {
--		if !os.IsNotExist(err) {
-+		if !os.IsNotExist(err) && !os.IsPermission(err) {
- 			panic(err)
- 		}
- 
diff --git a/pkgs/by-name/sc/scion-apps/package.nix b/pkgs/by-name/sc/scion-apps/package.nix
index 8882ef16a1c0..a91aeaa1d494 100644
--- a/pkgs/by-name/sc/scion-apps/package.nix
+++ b/pkgs/by-name/sc/scion-apps/package.nix
@@ -2,28 +2,24 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   openpam,
 }:
 
 buildGoModule {
   pname = "scion-apps";
-  version = "unstable-2025-03-12";
+  version = "0.6.0-unstable-2026-06-04";
 
   src = fetchFromGitHub {
     owner = "netsec-ethz";
     repo = "scion-apps";
-    rev = "55667b489898af09ae9d8290410da0be176549f9";
-    hash = "sha256-Tj0vtdYDmKbMpcO+t9KrtFewqdjusr0JRXpX6gY69WM=";
+    rev = "6c990ccb5b39fe0f7a23a3d8dcb4528439c3f5c5";
+    hash = "sha256-qbz6lGnCSzIH0r1nJ5+oAQquiehRBw7hxgEfbXM1/Yc=";
   };
 
-  vendorHash = "sha256-/gBtKgCDyoCnJLfH5WgTCdOvoYRpPn8x2OHW0uYQnGQ=";
+  vendorHash = "sha256-svC4FlQ/e5XjPKuHBYPvqy5l8nWWQTdg1Bf4KSANrMw=";
 
-  overrideModAttrs = old: {
-    # https://gitlab.com/cznic/libc/-/merge_requests/10
-    postBuild = ''
-      patch -p0 < ${./darwin-sandbox-fix.patch}
-    '';
-  };
+  __structuredAttrs = true;
 
   postPatch = ''
     substituteInPlace webapp/web/tests/health/scmpcheck.sh \
@@ -54,9 +50,10 @@ buildGoModule {
 
   ldflags = [
     "-s"
-    "-w"
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=master" ]; };
+
   meta = {
     description = "Public repository for SCION applications";
     homepage = "https://github.com/netsec-ethz/scion-apps";
