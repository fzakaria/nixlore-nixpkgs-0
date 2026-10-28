From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] tailscale: enable cmd/testwrapper race tests
Date: Wed, 28 Oct 2026 12:56:24 +0000
Message-ID: <580040.patch.abc2686037f4@nixpkgs.nixlore.dev>
In-Reply-To: <580040@nixpkgs.nixlore.dev>
References: <580040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580040/commits/abc2686037f495c38106991e4ef7f32f73f9172b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TestRaceAttributedToPassingTest and TestRaceSuppressesFlakyRetry run
`go test -race`, which needs cgo. Test cmd/testwrapper in its own
derivation with cgo enabled; the rest of cmd/ is still tested with
CGO_ENABLED=0, as it is built.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 36a5eaea9f912ddc1588251b0133c928fc4302ea)
---
 pkgs/by-name/ta/tailscale/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 94139c3326f3..471a7d4ea03c 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -136,10 +136,6 @@ buildGo127Module (finalAttrs: {
 
         # Fails because we vendor dependencies
         "TestLicenseHeaders"
-
-        # Runs `go test -race`, which requires cgo, but we build with CGO_ENABLED=0
-        "TestRaceAttributedToPassingTest" # cmd/testwrapper
-        "TestRaceSuppressesFlakyRetry" # cmd/testwrapper
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # syscall default route interface en0 differs from netstat
@@ -210,6 +206,12 @@ buildGo127Module (finalAttrs: {
       goTestGroups = {
         client = { };
         cmd = { };
+        # TestRace* run `go test -race`, which needs cgo.
+        "cmd/testwrapper" = old: {
+          env = old.env // {
+            CGO_ENABLED = 1;
+          };
+        };
         control = { };
         derp = { };
         drive = { };
