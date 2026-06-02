From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gocryptfs: add passthru.tests
Date: Tue, 02 Jun 2026 19:01:24 +0000
Message-ID: <527254.patch.d31f1369fb6e@nixpkgs.nixlore.dev>
In-Reply-To: <527254@nixpkgs.nixlore.dev>
References: <527254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527254/commits/d31f1369fb6e76feac0b96bdd6ff563010927b69
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gocryptfs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/gocryptfs/package.nix b/pkgs/by-name/go/gocryptfs/package.nix
index bb1d70ff710f..04de5bd09ea1 100644
--- a/pkgs/by-name/go/gocryptfs/package.nix
+++ b/pkgs/by-name/go/gocryptfs/package.nix
@@ -8,6 +8,7 @@
   pandoc,
   pkg-config,
   libfido2,
+  nixosTests,
 }:
 
 buildGoModule (finalAttrs: {
@@ -63,6 +64,8 @@ buildGoModule (finalAttrs: {
     ln -s $out/bin/gocryptfs $out/bin/mount.fuse.gocryptfs
   '';
 
+  passthru.tests.gocryptfs = nixosTests.gocryptfs;
+
   meta = {
     description = "Encrypted overlay filesystem written in Go";
     license = lib.licenses.mit;
