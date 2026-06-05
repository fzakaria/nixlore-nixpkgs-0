From: "phibkro" <71797726+phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.{shmop,sysvshm}, perlPackages.IPCShareLite: skip doCheck on darwin
Date: Fri, 05 Jun 2026 09:38:16 +0000
Message-ID: <528316.patch.ad8d56d1e46a@nixpkgs.nixlore.dev>
In-Reply-To: <528316@nixpkgs.nixlore.dev>
References: <528316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528316/commits/ad8d56d1e46a8e9952727400cf45b615a390d573
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All three packages fail on x86_64-darwin Hydra with the same root
cause: their tests create a SysV shared-memory segment via
shmop_open(IPC_PRIVATE) / IPC::ShareLite->new(...), which the darwin
build sandbox denies. The extensions themselves work at runtime; only
the tests trip the sandbox.

php_shmop:
  tests/shmop_open_private.phpt          FAIL (Failed to create share)
  tests/001.phpt, tests/002.phpt         FAIL (same root cause)

php_sysvshm: same — sandbox forbids shm_open with IPC_PRIVATE.

perl IPCShareLite:
  t/sharelite.t: "Failed to create share at t/sharelite.t line 18."
  Failed 13/14 subtests; module otherwise loads + compiles fine.

Following the existing precedent at perl-packages.nix:3439 and
php-packages.nix line 697 (`soap`) — `doCheck = !isDarwin` for tests
that exercise sandbox-forbidden capabilities. One PR covers all
twelve php variant × extension combinations (shmop + sysvshm × 6 php
attrs) plus the perl module.

Verified on x86_64-darwin (macOS 15.6.1, Intel Mac):
  php84Extensions.shmop      -> /nix/store/.../php-shmop-8.4.21
  php84Extensions.sysvshm    -> /nix/store/.../php-sysvshm-8.4.21
  perlPackages.IPCShareLite  -> /nix/store/.../IPC-ShareLite-0.17

x86_64-linux unchanged — the conditional evaluates to `true` there,
matching prior behaviour.

Fixes (representative Hydra failures):
  https://hydra.nixos.org/job/nixpkgs/nixpkgs-26.05-darwin/php84Extensions.shmop.x86_64-darwin
  https://hydra.nixos.org/job/nixpkgs/nixpkgs-26.05-darwin/php84Extensions.sysvshm.x86_64-darwin
  https://hydra.nixos.org/job/nixpkgs/nixpkgs-26.05-darwin/perlPackages.IPCShareLite.x86_64-darwin

Assisted-by: Claude Opus 4.7 <noreply@anthropic.com>
---
 pkgs/top-level/perl-packages.nix |  5 +++++
 pkgs/top-level/php-packages.nix  | 12 +++++++++++-
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ba53d10159e4..99e6465f878a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18041,6 +18041,11 @@ with self;
       url = "mirror://cpan/authors/id/A/AN/ANDYA/IPC-ShareLite-0.17.tar.gz";
       hash = "sha256-FNQGuR2pbWUh0NGoLSKjBidHZSJrhrClbn/93Plq578=";
     };
+    # t/sharelite.t calls IPC::ShareLite->new(...) which creates a SysV
+    # shared-memory segment. The darwin build sandbox denies that; the
+    # test bails with "Failed to create share at t/sharelite.t line 18"
+    # and 13/14 subtests get skipped. The module works at runtime.
+    doCheck = !stdenv.hostPlatform.isDarwin;
     meta = {
       description = "Lightweight interface to shared memory";
       license = with lib.licenses; [
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 4862bee32275..041cda313d76 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -665,7 +665,14 @@ lib.makeScope pkgs.newScope (
               name = "session";
               doCheck = false;
             }
-            { name = "shmop"; }
+            {
+              name = "shmop";
+              # Tests try to create a private SysV shared-memory segment
+              # via shmop_open(IPC_PRIVATE, …), which fails in the darwin
+              # build sandbox ("Failed to create share"). The extension
+              # itself works at runtime; skip the tests on darwin.
+              doCheck = !stdenv.hostPlatform.isDarwin;
+            }
             {
               name = "simplexml";
               buildInputs = [
@@ -721,6 +728,9 @@ lib.makeScope pkgs.newScope (
             {
               name = "sysvshm";
               configureFlags = [ "CFLAGS=-std=gnu17" ];
+              # Same as shmop above: the test creates a SysV shm segment
+              # which the darwin build sandbox forbids.
+              doCheck = !stdenv.hostPlatform.isDarwin;
             }
             {
               name = "tidy";
