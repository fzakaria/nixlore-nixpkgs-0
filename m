From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/radicle-ci-broker: init
Date: Sun, 24 Aug 2025 21:36:24 +0000
Message-ID: <436583.patch.c88215b4a8b4@nixpkgs.nixlore.dev>
In-Reply-To: <436583@nixpkgs.nixlore.dev>
References: <436583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436583/commits/c88215b4a8b4a08251a849548ecbd49a305aafca
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/radicle-ci-broker.nix             | 137 ++++++++++++++++++
 pkgs/by-name/ra/radicle-ci-broker/package.nix |   6 +-
 3 files changed, 143 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/radicle-ci-broker.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5edeb115fb5a..413240a23b8b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1281,6 +1281,7 @@ in
   radarr = runTest ./radarr.nix;
   radicale = runTest ./radicale.nix;
   radicle = runTest ./radicle.nix;
+  radicle-ci-broker = runTest ./radicle-ci-broker.nix;
   ragnarwm = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./ragnarwm.nix;
   rasdaemon = runTest ./rasdaemon.nix;
   rathole = runTest ./rathole.nix;
diff --git a/nixos/tests/radicle-ci-broker.nix b/nixos/tests/radicle-ci-broker.nix
new file mode 100644
index 000000000000..849192664571
--- /dev/null
+++ b/nixos/tests/radicle-ci-broker.nix
@@ -0,0 +1,137 @@
+{ lib, pkgs, ... }:
+
+let
+  seed-nid = "z6Mkg52RcwDrPKRzzHaYgBkHH3Gi5p4694fvPstVE9HTyMB6";
+  seed-ssh-keys = import ./ssh-keys.nix pkgs;
+
+  radicleConfig =
+    alias:
+    pkgs.writeText "config.json" (
+      builtins.toJSON {
+        preferredSeeds = [ "${seed-nid}@seed:8776" ];
+        node = { inherit alias; };
+      }
+    );
+in
+
+{
+  name = "radicle-ci-broker";
+  meta.maintainers = with lib.maintainers; [ defelo ];
+
+  nodes.seed = {
+    services.radicle = {
+      enable = true;
+      privateKeyFile = seed-ssh-keys.snakeOilEd25519PrivateKey;
+      publicKey = seed-ssh-keys.snakeOilEd25519PublicKey;
+      node.openFirewall = true;
+      settings = {
+        preferredSeeds = [ ];
+        node.alias = "seed";
+      };
+
+      ci = {
+        adapters.native.instances.native = { };
+        broker = {
+          enable = true;
+          settings.triggers = [
+            {
+              adapter = "native";
+              filters = [
+                {
+                  And = [
+                    { HasFile = ".radicle/native.yaml"; }
+                    "DefaultBranch"
+                  ];
+                }
+              ];
+            }
+          ];
+        };
+      };
+    };
+  };
+
+  nodes.alice =
+    { pkgs, ... }:
+    {
+      environment.etc."gitconfig".text = ''
+        [init]
+          defaultBranch = main
+        [user]
+          email = root@alice
+          name = alice
+      '';
+
+      environment.systemPackages = with pkgs; [
+        gitMinimal
+        radicle-node
+        radicle-job
+      ];
+    };
+
+  testScript = ''
+    import json
+    import time
+
+    start_all()
+
+    seed.wait_for_unit("radicle-ci-broker.service")
+
+    alice.succeed("rad auth --alias alice --stdin </dev/null")
+    alice.copy_from_host("${radicleConfig "alice"}", "/root/.radicle/config.json")
+    alice.succeed("rad node start")
+
+    alice_nid = alice.succeed("rad self --nid").strip()
+
+    alice.succeed("mkdir /tmp/repo")
+    alice.succeed("git -C /tmp/repo init")
+    alice.succeed("mkdir /tmp/repo/.radicle")
+    alice.succeed("echo 'shell: echo -n it works > /run/radicle-ci-broker/result' > /tmp/repo/.radicle/native.yaml")
+    alice.succeed("git -C /tmp/repo add .")
+    alice.succeed("git -C /tmp/repo commit -m init")
+
+    alice.succeed("cd /tmp/repo && rad init --name repo --description \"\" --default-branch main --public")
+    rid = alice.succeed("rad inspect --rid /tmp/repo").strip()
+
+    def git_head():
+      return alice.succeed("git -C /tmp/repo rev-parse HEAD").strip()
+
+    def list_runs(oid):
+      alice.succeed(f"rad sync {rid} -f")
+      jobs = json.loads(alice.succeed(f"rad job --repository {rid} list"))["jobs"]
+      return [
+        {"node_id": run["node_id"], **node_run}
+        for job in jobs if job["oid"] == oid
+        for run in job["runs"] for node_run in run["runs"]
+      ]
+
+    def run_succeeded(run):
+      return run["node_id"] == "${seed-nid}" and run["status"] == {"Finished": "Succeeded"}
+
+    def _retry(f):
+      for _ in range(10):
+        if out := f(): return out
+        time.sleep(1)
+      assert False
+
+    assert list_runs(head := git_head()) == []
+    seed.succeed(f"rad-system seed {rid}")
+    assert seed.wait_until_succeeds("cat /run/radicle-ci-broker/result") == "it works"
+    _retry(lambda: len(runs := list_runs(head)) == 1 and run_succeeded(runs[0]))
+
+    alice.succeed("echo 'shell: echo -n second commit > /run/radicle-ci-broker/result2' > /tmp/repo/.radicle/native.yaml")
+    alice.succeed("git -C /tmp/repo add .")
+    alice.succeed("git -C /tmp/repo commit -m 2")
+    assert list_runs(head := git_head()) == []
+    alice.succeed("git -C /tmp/repo push")
+    assert seed.wait_until_succeeds("cat /run/radicle-ci-broker/result2") == "second commit"
+    run = _retry(lambda: len(runs := list_runs(head)) == 1 and run_succeeded(run := runs[0]) and run)
+
+    seed.succeed("rm /run/radicle-ci-broker/result2")
+    seed.fail("cat /run/radicle-ci-broker/result2")
+    seed.succeed(f"cibtool-system trigger --repo repo --node {alice_nid} --commit main")
+    assert seed.wait_until_succeeds("cat /run/radicle-ci-broker/result2") == "second commit"
+    _retry(lambda: len(runs := sorted(list_runs(head), key=run.__ne__)) == 2
+      and runs[0] == run and runs[1]["run_id"] != run["run_id"] and run_succeeded(runs[1]))
+  '';
+}
diff --git a/pkgs/by-name/ra/radicle-ci-broker/package.nix b/pkgs/by-name/ra/radicle-ci-broker/package.nix
index a25b9d43276a..532466da8fa1 100644
--- a/pkgs/by-name/ra/radicle-ci-broker/package.nix
+++ b/pkgs/by-name/ra/radicle-ci-broker/package.nix
@@ -8,6 +8,7 @@
   sqlite,
   radicle-node,
   versionCheckHook,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -56,7 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    tests = { inherit (nixosTests) radicle-ci-broker; };
+    updateScript = ./update.sh;
+  };
 
   meta = {
     description = "Radicle CI broker";
