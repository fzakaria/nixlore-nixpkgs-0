From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixosTests.kapla: init
Date: Mon, 24 Aug 2026 13:35:54 +0000
Message-ID: <556069.patch.642e37001523@nixpkgs.nixlore.dev>
In-Reply-To: <556069@nixpkgs.nixlore.dev>
References: <556069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556069/commits/642e370015234bbe1cd1fd5628b0a0912a3b17fc
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/kapla.nix                         | 27 +++++++++++++++++++
 .../ocaml-modules/kapla/default.nix           |  8 +++++-
 3 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/kapla.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7a3d4536d6fb..1befaf299b73 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -900,6 +900,7 @@ in
   kanboard = runTest ./web-apps/kanboard.nix;
   kanidm = runTest ./kanidm.nix;
   kanidm-provisioning = runTest ./kanidm-provisioning.nix;
+  kapla = runTest ./kapla.nix;
   karakeep = runTest ./web-apps/karakeep.nix;
   karma = runTest ./karma.nix;
   kavita = runTest ./kavita.nix;
diff --git a/nixos/tests/kapla.nix b/nixos/tests/kapla.nix
new file mode 100644
index 000000000000..fb3da589396e
--- /dev/null
+++ b/nixos/tests/kapla.nix
@@ -0,0 +1,27 @@
+{ lib, ... }:
+{
+  name = "kapla";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.kapla = {
+        enable = true;
+        group = "users";
+      };
+    };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("kapla.service")
+
+    resource = machine.succeed('echo "Hello world!" | kapla encode -')
+    assert "Hello world!" in machine.succeed(f"kapla decode {resource.strip()}")
+  '';
+
+  meta = {
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+    teams = [ lib.teams.ngi ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/kapla/default.nix b/pkgs/development/ocaml-modules/kapla/default.nix
index a83155e1664b..96d4b29860e6 100644
--- a/pkgs/development/ocaml-modules/kapla/default.nix
+++ b/pkgs/development/ocaml-modules/kapla/default.nix
@@ -3,6 +3,7 @@
   buildDunePackage,
   fetchFromCodeberg,
   nix-update-script,
+  nixosTests,
   cmdliner,
   bytesrw,
   fmt,
@@ -70,7 +71,12 @@ buildDunePackage (finalAttrs: {
     csexp
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = {
+      inherit (nixosTests) kapla;
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "ERIS block storage and transport";
