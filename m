From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] contracts: init testing location
Date: Tue, 19 May 2026 20:35:43 +0000
Message-ID: <522054.patch.796ad663b323@nixpkgs.nixlore.dev>
In-Reply-To: <522054@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054/commits/796ad663b3232726402766b6a2eb5c8640eba58a
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/contracts/default.nix | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 nixos/tests/contracts/default.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e653dc42b9c2..d4b6c1eeb716 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -399,6 +399,7 @@ in
   containers-restart_networking = runTest ./containers-restart_networking.nix;
   containers-tmpfs = runTest ./containers-tmpfs.nix;
   containers-unified-hierarchy = runTest ./containers-unified-hierarchy.nix;
+  contracts = import ./contracts { inherit runTest; };
   convos = runTest ./convos.nix;
   coredns = runTest ./coredns.nix;
   corerad = runTest ./corerad.nix;
diff --git a/nixos/tests/contracts/default.nix b/nixos/tests/contracts/default.nix
new file mode 100644
index 000000000000..a0cb17be1ac8
--- /dev/null
+++ b/nixos/tests/contracts/default.nix
@@ -0,0 +1,13 @@
+{ runTest }:
+{
+  /*
+    Tests for contract providers should be added here.
+
+    Each contract has its generic test in a separate folder <contract name>/genericTest.nix.
+
+    To prove a provider implements a contract correctly, add a file under <contract name>/<provider name>.nix
+    which implements the generic test at <contract name>/default.nix. Then, add a line here in the form
+
+       <contract name>-<provider name> = runTest ./<contract name>/<provider name>.nix
+  */
+}
