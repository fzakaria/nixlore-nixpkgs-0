From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] tailscale: enable cmd/testwrapper race tests
Date: Wed, 07 Oct 2026 23:48:09 +0000
Message-ID: <571544.patch.36a5eaea9f91@nixpkgs.nixlore.dev>
In-Reply-To: <571544@nixpkgs.nixlore.dev>
References: <571544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571544/commits/36a5eaea9f912ddc1588251b0133c928fc4302ea
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TestRaceAttributedToPassingTest and TestRaceSuppressesFlakyRetry run
`go test -race`, which needs cgo. Test cmd/testwrapper in its own
derivation with cgo enabled; the rest of cmd/ is still tested with
CGO_ENABLED=0, as it is built.

Assisted-by: Claude Code (claude-opus-5-5)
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
