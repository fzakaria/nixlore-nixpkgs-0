From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: remove nixosTests
Date: Fri, 12 Dec 2025 16:20:31 +0000
Message-ID: <470182.patch.269eeafaef91@nixpkgs.nixlore.dev>
In-Reply-To: <470182@nixpkgs.nixlore.dev>
References: <470182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470182/commits/269eeafaef91e0504e436767679cb869b9a24c35
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the recent changes that makes any PR that rebuilds NixOS tests to
target `staging-nixos`, landing changing in `nixos-rebuild-ng` is
becoming annoying since we need to wait for the longer release cycle of
that branch.

Running `nixosTests` for every change is probably unnecessary because
different from the old `nixos-rebuild`, `nixos-rebuild-ng` includes lots
of unit tests so it is unlikely to break.

So let's remove it for now. We can still manually run nixosTests in a
specific PR with OfBorg if needed.
---
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index b62492b58b66..9752547a2d8a 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -9,12 +9,11 @@
   python3Packages,
   runCommand,
   scdoc,
+
   withShellFiles ? true,
   # Very long tmp dirs lead to "too long for Unix domain socket"
   # SSH ControlPath errors. Especially macOS sets long TMPDIR paths.
   withTmpdir ? if stdenv.hostPlatform.isDarwin then "/tmp" else null,
-  # passthru.tests
-  nixosTests,
 }:
 let
   executable = "nixos-rebuild";
@@ -94,12 +93,6 @@ python3Packages.buildPythonApplication rec {
       };
 
       tests = {
-        inherit (nixosTests)
-          # FIXME: this test is disabled since it times out in @ofborg
-          # nixos-rebuild-install-bootloader
-          nixos-rebuild-specialisations
-          nixos-rebuild-target-host
-          ;
         repl = callPackage ./tests/repl.nix { };
         # NOTE: this is a passthru test rather than a build-time test because we
         # want to keep the build closures small
