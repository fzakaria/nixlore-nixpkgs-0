From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipget: drop
Date: Thu, 26 Nov 2026 19:37:37 +0000
Message-ID: <593784.patch.5c8fa37bacb0@nixpkgs.nixlore.dev>
In-Reply-To: <593784@nixpkgs.nixlore.dev>
References: <593784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593784/commits/5c8fa37bacb0881c76b243c665915eafd7c4c497
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit f7552fc59470c78adc3dda23098d6c37758d0c8c)
---
 nixos/tests/all-tests.nix         |  1 -
 nixos/tests/ipget.nix             | 28 ---------------------
 pkgs/by-name/ip/ipget/package.nix | 42 -------------------------------
 pkgs/by-name/ku/kubo/package.nix  |  2 +-
 pkgs/top-level/aliases.nix        |  1 +
 5 files changed, 2 insertions(+), 72 deletions(-)
 delete mode 100644 nixos/tests/ipget.nix
 delete mode 100644 pkgs/by-name/ip/ipget/package.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 481e356ce582..a2ad4a214c24 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -922,7 +922,6 @@ in
   iocaine = runTest ./iocaine.nix;
   iodine = runTest ./iodine.nix;
   iosched = runTest ./iosched.nix;
-  ipget = runTest ./ipget.nix;
   ipv6 = runTest ./ipv6.nix;
   irqbalance = runTest ./irqbalance.nix;
   isolate = runTest ./isolate.nix;
diff --git a/nixos/tests/ipget.nix b/nixos/tests/ipget.nix
deleted file mode 100644
index 3c1f26ed348a..000000000000
--- a/nixos/tests/ipget.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, ... }:
-{
-  name = "ipget";
-  meta.maintainers = with lib.maintainers; [
-    Luflosi
-  ];
-
-  nodes.machine =
-    { config, pkgs, ... }:
-    {
-      services.kubo.enable = true;
-      environment.systemPackages = with pkgs; [ ipget ];
-    };
-
-  testScript = ''
-    start_all()
-
-    with subtest("Add file to IPFS"):
-        ipfs_hash = machine.succeed(
-            "echo -n fnord | ipfs add --quieter"
-        )
-
-    with subtest("Download the file with ipget"):
-        machine.succeed(f"ipget --output file.txt /ipfs/{ipfs_hash}")
-        contents = machine.succeed("cat file.txt")
-        assert contents == "fnord", f"Unexpected file contents: {contents}"
-  '';
-}
diff --git a/pkgs/by-name/ip/ipget/package.nix b/pkgs/by-name/ip/ipget/package.nix
deleted file mode 100644
index 14025468119a..000000000000
--- a/pkgs/by-name/ip/ipget/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-  nix-update-script,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "ipget";
-  version = "0.13.2";
-
-  src = fetchFromGitHub {
-    owner = "ipfs";
-    repo = "ipget";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-J3b3v8D/lmHOfqAKi4TvXlDd7CR2P8Nk2EEQEQg+j2E=";
-  };
-
-  vendorHash = "sha256-aQU9uX73xUeEf7QAt9Y+BQgjS4phP5+zTI54JH0kqRY=";
-
-  postPatch = ''
-    # main module (github.com/ipfs/ipget) does not contain package github.com/ipfs/ipget/sharness/dependencies
-    rm -r sharness/dependencies/
-  '';
-
-  doCheck = false;
-
-  passthru.tests = {
-    inherit (nixosTests) ipget;
-  };
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Retrieve files over IPFS and save them locally";
-    homepage = "https://ipfs.io/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Luflosi ];
-    mainProgram = "ipget";
-  };
-})
diff --git a/pkgs/by-name/ku/kubo/package.nix b/pkgs/by-name/ku/kubo/package.nix
index aff8bc62115a..629743604f30 100644
--- a/pkgs/by-name/ku/kubo/package.nix
+++ b/pkgs/by-name/ku/kubo/package.nix
@@ -34,7 +34,7 @@ buildGoModule rec {
   subPackages = [ "cmd/ipfs" ];
 
   passthru.tests = {
-    inherit (nixosTests) kubo ipget;
+    inherit (nixosTests) kubo;
     repoVersion = callPackage ./test-repoVersion.nix { };
   };
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4b04fd63e042..a1eeb692b8c3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1308,6 +1308,7 @@ mapAliases {
   ipfs-migrator = throw "'ipfs-migrator' has been renamed to/replaced by 'kubo-migrator'"; # Converted to throw 2025-10-27
   ipfs-migrator-all-fs-repo-migrations = throw "'ipfs-migrator-all-fs-repo-migrations' has been renamed to/replaced by 'kubo-fs-repo-migrations'"; # Converted to throw 2025-10-27
   ipfs-migrator-unwrapped = throw "'ipfs-migrator-unwrapped' has been renamed to/replaced by 'kubo-migrator-unwrapped'"; # Converted to throw 2025-10-27
+  ipget = throw "'ipget' has been removed as it is archived upstream; use 'ipfs get' from 'kubo' instead"; # Added 2026-11-25
   iqueue = throw "'iqueue' has been removed, as it was broken and unmaintained upstream"; # Added 2026-04-10
   ir.lv2 = ir-lv2; # Added 2025-09-37
   ircdHybrid = warnAlias "'ircdHybrid' has been renamed to 'ircd-hybrid'" ircd-hybrid; # Added 2026-02-08
