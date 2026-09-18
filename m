From: "DanConwayDev" <DanConwayDev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] ngit: provide D-Bus for Linux credential-store checks
Date: Fri, 18 Sep 2026 15:07:49 +0000
Message-ID: <564621.patch.34f39fa6e7f6@nixpkgs.nixlore.dev>
In-Reply-To: <564621@nixpkgs.nixlore.dev>
References: <564621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564621/commits/34f39fa6e7f630a4f2399468a28cb49e5dc5c955
X-GitHub-Login: DanConwayDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The released headless account tests start a private dbus-daemon to exercise
file fallback with a session bus but no Secret Service. Without the binary,
both bus-backed lifecycle tests fail at spawn with ENOENT.

Add dbus only to native check inputs on executable Linux targets. The tests
supply their own isolated bus configuration; no host session service or
keyring daemon is required. Runtime dependencies and other platforms remain
unchanged, and no tests are excluded.

Validation: inspected the released fixture's spawn path, checked formatting
and whitespace, and evaluated Linux, Darwin, UCRT64 and aarch64 cross inputs.
Only executable Linux checks include dbus. Full tests await review CI.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ng/ngit/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ng/ngit/package.nix b/pkgs/by-name/ng/ngit/package.nix
index 5b66cced0c5f..76c41f7664dc 100644
--- a/pkgs/by-name/ng/ngit/package.nix
+++ b/pkgs/by-name/ng/ngit/package.nix
@@ -1,5 +1,6 @@
 {
   cacert,
+  dbus,
   fetchgit,
   git,
   lib,
@@ -72,11 +73,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # or newer on PATH.
   propagatedUserEnvPkgs = lib.optionals stdenv.hostPlatform.isUnix [ git ];
 
-  nativeCheckInputs = lib.optionals (canRunChecks && stdenv.hostPlatform.isUnix) [
-    cacert
-    git
-    ngit-grasp
-  ];
+  nativeCheckInputs =
+    lib.optionals (canRunChecks && stdenv.hostPlatform.isUnix) [
+      cacert
+      git
+      ngit-grasp
+    ]
+    ++ lib.optionals (canRunChecks && stdenv.hostPlatform.isLinux) [ dbus ];
 
   # Windows target binaries cannot be executed by the cross-build worker.
   # Upstream CI provides Windows compilation and selected unit-test coverage;
