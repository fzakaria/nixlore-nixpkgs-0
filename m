From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_26: 26.9.0 -> 26.10.0
Date: Tue, 22 Sep 2026 09:55:10 +0000
Message-ID: <565796.patch.f471703f8f33@nixpkgs.nixlore.dev>
In-Reply-To: <565796@nixpkgs.nixlore.dev>
References: <565796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565796/commits/f471703f8f33d7c117b0c606d91f5dfbf79c3c51
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f1b00de6c1bd1a19bdaf28bc2cde5be0716b6b16)
---
 pkgs/development/web/nodejs/nodejs.nix | 5 +----
 pkgs/development/web/nodejs/v26.nix    | 4 ++--
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 86ab9f372df8..0412e0555ec7 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -542,6 +542,7 @@ let
             # Those are annoyingly flaky, but not enough to be marked as such upstream.
             ++ lib.optional (majorVersion == "22") "test-child-process-stdout-flush-exit"
             ++ lib.optional (majorVersion == "22" && stdenv.hostPlatform.isRiscV64) "test-worker-messaging"
+            ++ lib.optional (majorVersion == "26" && !stdenv.buildPlatform.isDarwin) "test-net-boundsocket"
             ++ lib.optional (
               majorVersion == "22" && stdenv.buildPlatform.isDarwin
             ) "test/sequential/test-http-server-request-timeouts-mixed.js"
@@ -551,10 +552,6 @@ let
             # patch does not apply
             ++ lib.optional (!lib.versionAtLeast version "24") "test-tls-junk-server"
             ++ lib.optional (majorVersion == "22") "test-tls-alert-handling"
-            # https://github.com/NixOS/nixpkgs/issues/564449
-            ++ lib.optional (
-              majorVersion == "26" && !stdenv.buildPlatform.isDarwin
-            ) "test-fs-cp-async-file-modes"
           )
         }"
       ];
diff --git a/pkgs/development/web/nodejs/v26.nix b/pkgs/development/web/nodejs/v26.nix
index e204d6b3e4b6..7035607ca7fc 100644
--- a/pkgs/development/web/nodejs/v26.nix
+++ b/pkgs/development/web/nodejs/v26.nix
@@ -23,8 +23,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "26.9.0";
-  sha256 = "47b970d88511b429e587b740fa733176909d2a2005a29662f01b05205f58468b";
+  version = "26.10.0";
+  sha256 = "7b3a546d33cb7e15a43bdd7a57e0be5d5fd5ffc553e6e4c120033e66f0ba20c5";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
