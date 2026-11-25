From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/tests/ghostunnel{,-modular}: add variants without nscd
Date: Wed, 25 Nov 2026 18:29:27 +0000
Message-ID: <593212.patch.76e85bcca99e@nixpkgs.nixlore.dev>
In-Reply-To: <593212@nixpkgs.nixlore.dev>
References: <593212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593212/commits/76e85bcca99e827e51fa3f5bc76d4b3f1d7ac96b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With nscd, glibc asks nscd over /run/nscd/socket, and nscd reads
/etc/hosts in its own process.
Without nscd, ghostunnel reads it directly, so the variants also
cover what a restriction on ghostunnel's file access can break.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Robert Hensing <robert@roberthensing.nl>
---
 nixos/tests/all-tests.nix                  |  2 ++
 nixos/tests/ghostunnel-modular/no-nscd.nix | 10 ++++++++++
 nixos/tests/ghostunnel/no-nscd.nix         | 10 ++++++++++
 pkgs/by-name/gh/ghostunnel/package.nix     |  2 ++
 4 files changed, 24 insertions(+)
 create mode 100644 nixos/tests/ghostunnel-modular/no-nscd.nix
 create mode 100644 nixos/tests/ghostunnel/no-nscd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e4214d2252d0..e1cc5e8394af 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -753,6 +753,8 @@ in
   ghostfolio = runTest ./ghostfolio.nix;
   ghostunnel = runTest ./ghostunnel;
   ghostunnel-modular = runTest ./ghostunnel-modular;
+  ghostunnel-modular-no-nscd = runTest ./ghostunnel-modular/no-nscd.nix;
+  ghostunnel-no-nscd = runTest ./ghostunnel/no-nscd.nix;
   git-pages-modular = runTest ./git-pages.nix;
   gitdaemon = runTest ./gitdaemon.nix;
   gitea = import ./gitea.nix {
diff --git a/nixos/tests/ghostunnel-modular/no-nscd.nix b/nixos/tests/ghostunnel-modular/no-nscd.nix
new file mode 100644
index 000000000000..382c53d5d130
--- /dev/null
+++ b/nixos/tests/ghostunnel-modular/no-nscd.nix
@@ -0,0 +1,10 @@
+{ lib, ... }:
+{
+  imports = [ ./default.nix ];
+  name = lib.mkForce "ghostunnel-modular-no-nscd";
+  nodes.service = {
+    # Without nscd, ghostunnel reads /etc/hosts itself.
+    services.nscd.enable = false;
+    system.nssModules = lib.mkForce [ ];
+  };
+}
diff --git a/nixos/tests/ghostunnel/no-nscd.nix b/nixos/tests/ghostunnel/no-nscd.nix
new file mode 100644
index 000000000000..2301972938a1
--- /dev/null
+++ b/nixos/tests/ghostunnel/no-nscd.nix
@@ -0,0 +1,10 @@
+{ lib, ... }:
+{
+  imports = [ ./default.nix ];
+  name = lib.mkForce "ghostunnel-no-nscd";
+  nodes.service = {
+    # Without nscd, ghostunnel reads /etc/hosts itself.
+    services.nscd.enable = false;
+    system.nssModules = lib.mkForce [ ];
+  };
+}
diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
index 453aca6a4c44..210a2f053bda 100644
--- a/pkgs/by-name/gh/ghostunnel/package.nix
+++ b/pkgs/by-name/gh/ghostunnel/package.nix
@@ -33,7 +33,9 @@ buildGo127Module (finalAttrs: {
 
   passthru.tests = {
     nixos = nixosTests.ghostunnel;
+    nixos-no-nscd = nixosTests.ghostunnel-no-nscd;
     nixos-modular = nixosTests.ghostunnel-modular;
+    nixos-modular-no-nscd = nixosTests.ghostunnel-modular-no-nscd;
     podman = nixosTests.podman-tls-ghostunnel;
   };
 
