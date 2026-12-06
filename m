From: "Lonny Wong" <lonnywong@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsshd: 0.1.8 -> 0.1.11
Date: Sun, 06 Dec 2026 11:45:38 +0000
Message-ID: <598291.patch.16d8ea6ca2e1@nixpkgs.nixlore.dev>
In-Reply-To: <598291@nixpkgs.nixlore.dev>
References: <598291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598291/commits/16d8ea6ca2e13c606894aaf06d6769c950b42a9e
X-GitHub-Login: lonnywong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0fdd4ebb4c898360f3fcb1339c453fdc0b7a7cbc)
---
 pkgs/by-name/ts/tsshd/package.nix | 36 ++++++++++++++-----------------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ts/tsshd/package.nix b/pkgs/by-name/ts/tsshd/package.nix
index e583e912644c..11324869fc8e 100644
--- a/pkgs/by-name/ts/tsshd/package.nix
+++ b/pkgs/by-name/ts/tsshd/package.nix
@@ -2,56 +2,52 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  stdenv,
+  fetchpatch,
+  python3,
   versionCheckHook,
   nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "tsshd";
-  version = "0.1.8";
+  version = "0.1.11";
 
   src = fetchFromGitHub {
     owner = "trzsz";
     repo = finalAttrs.pname;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YqSSJA/jP8WRbfwC5fxFE4su01ZEPQNmiNRr96pDE1g=";
+    hash = "sha256-WJ951pYymDkNDdEZiHM9XNG8+IJgeMVhZPlUwH2un2Q=";
   };
 
-  vendorHash = "sha256-HJWxphZuBh3gXPoEqL/EVGtwdWyW+cMSQhKyfSymKG0=";
+  vendorHash = "sha256-45UmfPskyoamoFV+gXnHvqakH0g3C5nRFS80HfXiR2Q=";
 
   ldflags = [
     "-s"
     "-w"
   ];
 
+  patches = [
+    (fetchpatch {
+      name = "session-tests-0.1.11.patch";
+      url = "https://github.com/trzsz/tsshd/commit/f1c022780e481b809e46febf5249c9705133603b.patch";
+      hash = "sha256-xBFhaMt5bfyNBIzPAmORigvjuiiXylhkh3Fes1r06Z0=";
+    })
+  ];
+
   # Enable for upstream KCP and QUIC tests which require UDP binding on localhost
   __darwinAllowLocalNetworking = true;
 
-  checkFlags =
-    let
-      skippedTests = [
-        # `quic.DialAddr` of `quic-go` invokes UDP writing with `sendmsg` from address `[::]`,
-        # causing these tests to fail even with the `__darwinAllowLocalNetworking` flag enabled.
-        "TestQUIC_InitialPacketSize"
-        "TestQUIC_RespectMTU"
-        "TestQUIC_CertValidation"
-      ];
-    in
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$"
-    ];
-
   doInstallCheck = true;
   nativeCheckInputs = [
     versionCheckHook
+    python3
   ];
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Server for `trzsz-ssh`(`tssh`) that supports connection migration for roaming";
-    homepage = "https://github.com/trzsz/tsshd";
+    description = "UDP-based SSH server for the trzsz-ssh (tssh) client with seamless roaming and auto-reconnect";
+    homepage = "https://trzsz.github.io/tsshd";
     changelog = "https://github.com/trzsz/tsshd/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ljxfstorm ];
