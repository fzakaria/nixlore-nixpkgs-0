From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nordvpn: expand checkPhase test coverage
Date: Tue, 29 Sep 2026 14:42:20 +0000
Message-ID: <568291.patch.4a156cc7b4e4@nixpkgs.nixlore.dev>
In-Reply-To: <568291@nixpkgs.nixlore.dev>
References: <568291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568291/commits/4a156cc7b4e499c3f3a8888c78d58ed6ab3e41b7
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run cli/fileshare/norduser tests recursively, and run the daemon test
suite with an explicit skip list for tests requiring network access,
root/CAP_NET_ADMIN, or network state the sandbox does not provide.

Join the skip patterns into one quoted regex. Splitting shell string
fragments across indented lines left a trailing empty alternative in
the first argument, unintentionally skipping all daemon tests.

Co-authored-by: different-error <tundra.louse2584@eagereverest.com>
Assisted-by: Claude Code (Sonnet 5, claude-sonnet-5)
Assisted-by: OpenCode (GPT-6.1 Sol, openai/gpt-6.1-sol)
---
 pkgs/by-name/no/nordvpn/cli.nix | 35 ++++++++++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
index 13078bf4bc64..9d7a01df5085 100644
--- a/pkgs/by-name/no/nordvpn/cli.nix
+++ b/pkgs/by-name/no/nordvpn/cli.nix
@@ -85,11 +85,36 @@ buildGoModule (finalAttrs: {
   checkPhase = ''
     runHook preCheck
 
-    go test ./cli
-    # skip tests that require network access
-    go test ./daemon -skip \
-        'TestTransports|TestH1Transport_RoundTrip|Test.*FileList_RealURL'
-    go test ./norduser
+    go test ./cli/...
+    go test ./fileshare/...
+    go test ./norduser/...
+
+    # skip tests requiring network access, root/CAP_NET_ADMIN,
+    # or network state the sandbox doesn't provide
+    # skip libtelio tests as the package lacks meshnet support
+    go test $(go list ./daemon/... | grep -v /daemon/vpn/nordlynx/libtelio) -skip ${
+      lib.escapeShellArg (
+        lib.concatStringsSep "|" [
+          "Test.*FileList_RealURL"
+          "TestAddAllowlistRules"
+          "TestAddDevice"
+          "TestConnectionInfo_TransferRatesShallBeProvidedOnlyForConnectedState"
+          "TestCustomTable"
+          "TestDiscoverNameserverIp"
+          "TestFwmarkRule"
+          "TestH1Transport_RoundTrip"
+          "TestMeshnetRuleset"
+          "TestMultiFwmarkRule"
+          "TestNetlinkManager_SetUnset"
+          "TestRouter_Add"
+          "TestSetMTU"
+          "TestSuppressRule"
+          "TestTransports"
+          "TestUpWGInterface"
+          "TestVPNRuleset"
+        ]
+      )
+    }
 
     runHook postCheck
   '';
