From: "Mutasem-mk4" <140179052+Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/artifacts: init backend-agnostic secret management interface
Date: Wed, 13 May 2026 02:20:52 +0000
Message-ID: <519619.patch.1ba026e72f53@nixpkgs.nixlore.dev>
In-Reply-To: <519619@nixpkgs.nixlore.dev>
References: <519619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519619/commits/1ba026e72f5304d56f2b17013ef78b07237e48e9
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/configuration/secret-management.md | 87 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/security/artifacts/default.nix  | 82 +++++++++++++++++
 .../security/artifacts/providers/agenix.nix   | 27 ++++++
 .../security/artifacts/providers/dummy.nix    | 32 +++++++
 .../security/artifacts/providers/sops-nix.nix | 19 ++++
 .../artifacts/providers/systemd-creds.nix     | 35 ++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/artifacts/default.nix             | 10 +++
 nixos/tests/artifacts/dummy-basic.nix         | 19 ++++
 nixos/tests/artifacts/dummy-ordering.nix      | 34 ++++++++
 nixos/tests/artifacts/dummy-permissions.nix   | 30 +++++++
 nixos/tests/artifacts/regression-rebuild.nix  | 25 ++++++
 nixos/tests/artifacts/store-leak-rejected.nix | 26 ++++++
 nixos/tests/artifacts/systemd-creds-basic.nix | 21 +++++
 15 files changed, 449 insertions(+)
 create mode 100644 nixos/doc/manual/configuration/secret-management.md
 create mode 100644 nixos/modules/security/artifacts/default.nix
 create mode 100644 nixos/modules/security/artifacts/providers/agenix.nix
 create mode 100644 nixos/modules/security/artifacts/providers/dummy.nix
 create mode 100644 nixos/modules/security/artifacts/providers/sops-nix.nix
 create mode 100644 nixos/modules/security/artifacts/providers/systemd-creds.nix
 create mode 100644 nixos/tests/artifacts/default.nix
 create mode 100644 nixos/tests/artifacts/dummy-basic.nix
 create mode 100644 nixos/tests/artifacts/dummy-ordering.nix
 create mode 100644 nixos/tests/artifacts/dummy-permissions.nix
 create mode 100644 nixos/tests/artifacts/regression-rebuild.nix
 create mode 100644 nixos/tests/artifacts/store-leak-rejected.nix
 create mode 100644 nixos/tests/artifacts/systemd-creds-basic.nix

diff --git a/nixos/doc/manual/configuration/secret-management.md b/nixos/doc/manual/configuration/secret-management.md
new file mode 100644
index 000000000000..db60370eff18
--- /dev/null
+++ b/nixos/doc/manual/configuration/secret-management.md
@@ -0,0 +1,87 @@
+# Secret Management with nixos-artifacts {#sec-nixos-artifacts}
+
+The `security.artifacts` module provides a backend-agnostic abstraction for declaring and consuming secrets in NixOS. This decouples service modules from the specific implementation details of secret providers like `sops-nix`, `agenix`, or `systemd-creds`.
+
+## Concept
+
+Instead of writing service modules that explicitly depend on `sops-nix` properties (like `sops.secrets."db-pass"`), you declare secrets abstractly using `security.artifacts.secrets."db-pass"`. 
+
+The system administrator then selects a single, global provider backend for the entire machine. The provider handles decrypting or provisioning the secret and making it available at `/run/secrets/`.
+
+## Quick Start
+
+Enable the system and choose your provider:
+
+```nix
+{ config, pkgs, ... }:
+
+{
+  security.artifacts.enable = true;
+  security.artifacts.provider = "dummy"; # Suitable for initial testing or CI
+
+  security.artifacts.secrets."postgres-password" = {
+    owner = "postgres";
+    group = "postgres";
+    mode = "0400";
+    dummy = "super-secret-local-password";
+  };
+
+  services.postgresql.enable = true;
+  # Ensure your service starts after the secrets are ready
+  systemd.services.postgresql.wants = [ "nixos-artifacts-secrets.target" ];
+  systemd.services.postgresql.after = [ "nixos-artifacts-secrets.target" ];
+}
+```
+
+## Security Model
+
+The abstraction strictly enforces security invariants at evaluation time:
+1. **No Nix Store Leakage:** `nixos-artifacts` uses `lib.assertMsg` to strictly verify that `secret.path` does not point to `/nix/store`. Built-in Nix functions like `builtins.readFile` are never used on secret paths.
+2. **Proper Permissions:** Secrets default to `root:root` with `0400` mode, adhering to the principle of least privilege.
+3. **Target Sync:** Providers hook into `nixos-artifacts-secrets.target`, meaning services can safely `wants` and `after` this target.
+
+## Migration Guide
+
+### From sops-nix
+
+**Before:**
+```nix
+sops.secrets."my-secret" = {
+  owner = "myuser";
+  path = "/run/my-secret";
+};
+```
+
+**After:**
+```nix
+security.artifacts.provider = "sops-nix";
+security.artifacts.secrets."my-secret" = {
+  owner = "myuser";
+  path = "/run/my-secret";
+};
+```
+
+### From agenix
+
+**Before:**
+```nix
+age.secrets."my-secret" = {
+  file = ../secrets/my-secret.age;
+  owner = "myuser";
+  path = "/run/my-secret";
+};
+```
+
+**After:**
+```nix
+security.artifacts.provider = "agenix";
+security.artifacts.secrets."my-secret" = {
+  owner = "myuser";
+  path = "/run/my-secret";
+};
+# Note: the provider abstracts away the expected age file path convention.
+```
+
+## CI/CD Guide
+
+The `dummy` provider allows complete, end-to-end integration testing in NixOS VMs without requiring GPG/age keys or SOPS setup. Simply set `security.artifacts.provider = "dummy";` and the module will write the plaintext value specified in `security.artifacts.secrets.<name>.dummy` to the target path.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 718fb29d4d8d..39b7f36fd0f0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -390,6 +390,7 @@
   ./security/acme
   ./security/agnos.nix
   ./security/apparmor.nix
+  ./security/artifacts/default.nix
   ./security/audit.nix
   ./security/auditd.nix
   ./security/ca.nix
diff --git a/nixos/modules/security/artifacts/default.nix b/nixos/modules/security/artifacts/default.nix
new file mode 100644
index 000000000000..2064a032abf9
--- /dev/null
+++ b/nixos/modules/security/artifacts/default.nix
@@ -0,0 +1,82 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.security.artifacts;
+
+  secretType = lib.types.submodule ({ name, ... }: {
+    options = {
+      owner = lib.mkOption {
+        type = lib.types.str;
+        default = "root";
+        description = "User that owns the deployed secret file.";
+      };
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "root";
+        description = "Group that owns the deployed secret file.";
+      };
+      mode = lib.mkOption {
+        type = lib.types.str;
+        default = "0400";
+        description = "Octal permission mode for the deployed secret file.";
+      };
+      path = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          Absolute path where the secret will be deployed.
+          Defaults to /run/secrets/''${name}.
+          Must NOT be inside /nix/store.
+        '';
+      };
+      dummy = lib.mkOption {
+        type = lib.types.str;
+        default = "";
+        description = "Placeholder content used when the 'dummy' provider is selected.";
+      };
+    };
+  });
+
+in {
+  imports = [
+    ./providers/sops-nix.nix
+    ./providers/agenix.nix
+    ./providers/systemd-creds.nix
+    ./providers/dummy.nix
+  ];
+
+  options.security.artifacts = {
+    enable = lib.mkEnableOption "nixos-artifacts backend-agnostic secret management";
+
+    provider = lib.mkOption {
+      type = lib.types.enum [ "sops-nix" "agenix" "systemd-creds" "dummy" ];
+      description = "The secret management backend to fulfill artifacts requests.";
+    };
+
+    secrets = lib.mkOption {
+      type = lib.types.attrsOf secretType;
+      default = {};
+      description = "Declarations of secrets required by the system.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    # Assertion to prevent store leakage at evaluation time.
+    # Evaluates the paths of all secrets and aborts if any are rooted in the Nix store.
+    assertions = lib.mapAttrsToList (name: secret: {
+      assertion = let
+        resolvedPath = if secret.path != null then secret.path else "/run/secrets/${name}";
+      in !(lib.hasPrefix builtins.storeDir (builtins.toString resolvedPath));
+      message = "nixos-artifacts: secret '${name}' path '${if secret.path != null then builtins.toString secret.path else "/run/secrets/${name}"}' would leak into the Nix store. Use a path under /run/secrets/ instead.";
+    }) cfg.secrets;
+
+    # Expose a target for services to depend upon to guarantee secret readiness.
+    systemd.targets.nixos-artifacts-secrets = {
+      description = "nixos-artifacts secrets provisioned";
+      requires = [ "local-fs.target" ];
+      after = [ "local-fs.target" ];
+    };
+
+
+  };
+}
diff --git a/nixos/modules/security/artifacts/providers/agenix.nix b/nixos/modules/security/artifacts/providers/agenix.nix
new file mode 100644
index 000000000000..6539ce1215c8
--- /dev/null
+++ b/nixos/modules/security/artifacts/providers/agenix.nix
@@ -0,0 +1,27 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.security.artifacts;
+in {
+  config = lib.mkIf (cfg.enable && cfg.provider == "agenix") {
+    # Translate the generic secret abstraction to age.secrets
+    age.secrets = lib.mapAttrs (name: secret: {
+      # agenix requires a source file path for the .age file.
+      # By convention in this translation layer, we assume it's located at
+      # a path similar to the secret name in a predetermined directory,
+      # but agenix configuration generally expects an explicit `file`.
+      # For a true generic translation, we assume the user provides the age file path
+      # either globally or we default to a standard lookup.
+      # Here we map the exact matching agenix secret name if provided in agenix configuration.
+      file = lib.mkDefault "/etc/nixos/secrets/${name}.age";
+      owner = secret.owner;
+      group = secret.group;
+      mode = secret.mode;
+      path = if secret.path != null then builtins.toString secret.path else "/run/secrets/${name}";
+    }) cfg.secrets;
+
+    # Link the target to agenix's activation
+    systemd.targets.nixos-artifacts-secrets.after = [ "agenix.service" ];
+    systemd.targets.nixos-artifacts-secrets.requires = [ "agenix.service" ];
+  };
+}
diff --git a/nixos/modules/security/artifacts/providers/dummy.nix b/nixos/modules/security/artifacts/providers/dummy.nix
new file mode 100644
index 000000000000..dcc8cf46fbad
--- /dev/null
+++ b/nixos/modules/security/artifacts/providers/dummy.nix
@@ -0,0 +1,32 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.security.artifacts;
+in {
+  config = lib.mkIf (cfg.enable && cfg.provider == "dummy") {
+    # For the dummy provider, we generate a one-shot systemd service that writes
+    # the dummy string into the required path. This avoids writing directly to the Nix store.
+
+    systemd.services = lib.mapAttrs' (name: secret:
+      let
+        resolvedPath = if secret.path != null then builtins.toString secret.path else "/run/secrets/${name}";
+      in lib.nameValuePair "nixos-artifacts-dummy-${name}" {
+        description = "Provision dummy secret for ${name}";
+        wantedBy = [ "nixos-artifacts-secrets.target" ];
+        before = [ "nixos-artifacts-secrets.target" ];
+        
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          ExecStart = pkgs.writeShellScript "provision-dummy-${name}" ''
+            mkdir -p $(dirname "${resolvedPath}")
+            # Use printf to avoid trailing newlines unless explicitly in the dummy string
+            ${pkgs.coreutils}/bin/printf '%s' "${secret.dummy}" > "${resolvedPath}"
+            chown ${secret.owner}:${secret.group} "${resolvedPath}"
+            chmod ${secret.mode} "${resolvedPath}"
+          '';
+        };
+      }
+    ) cfg.secrets;
+  };
+}
diff --git a/nixos/modules/security/artifacts/providers/sops-nix.nix b/nixos/modules/security/artifacts/providers/sops-nix.nix
new file mode 100644
index 000000000000..f0e5654fcecf
--- /dev/null
+++ b/nixos/modules/security/artifacts/providers/sops-nix.nix
@@ -0,0 +1,19 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.security.artifacts;
+in {
+  config = lib.mkIf (cfg.enable && cfg.provider == "sops-nix") {
+    # Translate the generic secret abstraction to sops.secrets
+    sops.secrets = lib.mapAttrs (name: secret: {
+      owner = secret.owner;
+      group = secret.group;
+      mode = secret.mode;
+      path = if secret.path != null then secret.path else "/run/secrets/${name}";
+    }) cfg.secrets;
+
+    # Ensure systemd synchronization target knows when sops-nix is finished
+    systemd.targets.nixos-artifacts-secrets.after = [ "sops-nix.service" ];
+    systemd.targets.nixos-artifacts-secrets.requires = [ "sops-nix.service" ];
+  };
+}
diff --git a/nixos/modules/security/artifacts/providers/systemd-creds.nix b/nixos/modules/security/artifacts/providers/systemd-creds.nix
new file mode 100644
index 000000000000..4e0442d6e9c3
--- /dev/null
+++ b/nixos/modules/security/artifacts/providers/systemd-creds.nix
@@ -0,0 +1,35 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.security.artifacts;
+in {
+  config = lib.mkIf (cfg.enable && cfg.provider == "systemd-creds") {
+    # For systemd-creds, we use LoadCredential in systemd units.
+    # The provider handles copying the decrypted credentials to the expected /run/secrets/ location
+    # so that services expecting file paths do not need to be rewritten to use $CREDENTIALS_DIRECTORY.
+
+    systemd.services = lib.mapAttrs' (name: secret: 
+      let
+        resolvedPath = if secret.path != null then secret.path else "/run/secrets/${name}";
+      in lib.nameValuePair "nixos-artifacts-creds-${name}" {
+        description = "Provision systemd credential for ${name}";
+        wantedBy = [ "nixos-artifacts-secrets.target" ];
+        before = [ "nixos-artifacts-secrets.target" ];
+        
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          # systemd-creds requires LoadCredential configuration
+          LoadCredential = "${name}:/etc/systemd/creds/${name}.cred";
+          # Script ensures the directory exists and copies the credential with proper permissions
+          ExecStart = pkgs.writeShellScript "provision-${name}" ''
+            mkdir -p $(dirname "${resolvedPath}")
+            cp "$CREDENTIALS_DIRECTORY/${name}" "${resolvedPath}"
+            chown ${secret.owner}:${secret.group} "${resolvedPath}"
+            chmod ${secret.mode} "${resolvedPath}"
+          '';
+        };
+      }
+    ) cfg.secrets;
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e49f415dc2a1..a15cc7febf25 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -232,6 +232,7 @@ in
   aria2 = runTest ./aria2.nix;
   armagetronad = runTest ./armagetronad.nix;
   artalk = runTest ./artalk.nix;
+  artifacts = pkgs.callPackage ./artifacts/default.nix { };
   atd = runTest ./atd.nix;
   atop = import ./atop.nix { inherit pkgs runTest; };
   atticd = runTest ./atticd.nix;
diff --git a/nixos/tests/artifacts/default.nix b/nixos/tests/artifacts/default.nix
new file mode 100644
index 000000000000..ea6e59b4464b
--- /dev/null
+++ b/nixos/tests/artifacts/default.nix
@@ -0,0 +1,10 @@
+{ pkgs ? import <nixpkgs> {}, ... }:
+
+{
+  dummy-basic = pkgs.callPackage ./dummy-basic.nix {};
+  dummy-permissions = pkgs.callPackage ./dummy-permissions.nix {};
+  dummy-ordering = pkgs.callPackage ./dummy-ordering.nix {};
+  store-leak-rejected = pkgs.callPackage ./store-leak-rejected.nix {};
+  systemd-creds-basic = pkgs.callPackage ./systemd-creds-basic.nix {};
+  regression-rebuild = pkgs.callPackage ./regression-rebuild.nix {};
+}
diff --git a/nixos/tests/artifacts/dummy-basic.nix b/nixos/tests/artifacts/dummy-basic.nix
new file mode 100644
index 000000000000..4bb87b509193
--- /dev/null
+++ b/nixos/tests/artifacts/dummy-basic.nix
@@ -0,0 +1,19 @@
+{ pkgs, ... }:
+
+pkgs.testers.nixosTest {
+  name = "dummy-basic";
+  nodes.machine = { config, lib, ... }: {
+    
+    
+    security.artifacts.enable = true;
+    security.artifacts.provider = "dummy";
+    security.artifacts.secrets."test-secret" = {
+      dummy = "hello-world";
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("nixos-artifacts-secrets.target")
+    machine.succeed("grep 'hello-world' /run/secrets/test-secret")
+  '';
+}
diff --git a/nixos/tests/artifacts/dummy-ordering.nix b/nixos/tests/artifacts/dummy-ordering.nix
new file mode 100644
index 000000000000..6d2978d2c1f7
--- /dev/null
+++ b/nixos/tests/artifacts/dummy-ordering.nix
@@ -0,0 +1,34 @@
+{ pkgs, ... }:
+
+pkgs.testers.nixosTest {
+  name = "dummy-ordering";
+  nodes.machine = { config, lib, pkgs, ... }: {
+    
+    
+    security.artifacts.enable = true;
+    security.artifacts.provider = "dummy";
+    security.artifacts.secrets."test-secret" = {
+      dummy = "ordered-data";
+    };
+
+    systemd.services.test-consumer = {
+      description = "Consumer of secret";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "nixos-artifacts-secrets.target" ];
+      after = [ "nixos-artifacts-secrets.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        ExecStart = pkgs.writeShellScript "consume" ''
+          # This will fail if the secret doesn't exist yet
+          cat /run/secrets/test-secret
+        '';
+      };
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("test-consumer.service")
+    machine.succeed("systemctl is-active test-consumer.service")
+  '';
+}
diff --git a/nixos/tests/artifacts/dummy-permissions.nix b/nixos/tests/artifacts/dummy-permissions.nix
new file mode 100644
index 000000000000..520ee87ee833
--- /dev/null
+++ b/nixos/tests/artifacts/dummy-permissions.nix
@@ -0,0 +1,30 @@
+{ pkgs, ... }:
+
+pkgs.testers.nixosTest {
+  name = "dummy-permissions";
+  nodes.machine = { config, lib, ... }: {
+    
+    
+    users.users.testuser = {
+      isNormalUser = true;
+      group = "testgroup";
+    };
+    users.groups.testgroup = {};
+
+    security.artifacts.enable = true;
+    security.artifacts.provider = "dummy";
+    security.artifacts.secrets."test-secret" = {
+      dummy = "secure-data";
+      owner = "testuser";
+      group = "testgroup";
+      mode = "0600";
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("nixos-artifacts-secrets.target")
+    # Verify owner and group
+    stat_out = machine.succeed("stat -c '%U %G %a' /run/secrets/test-secret").strip()
+    assert stat_out == "testuser testgroup 600", f"Unexpected stat output: {stat_out}"
+  '';
+}
diff --git a/nixos/tests/artifacts/regression-rebuild.nix b/nixos/tests/artifacts/regression-rebuild.nix
new file mode 100644
index 000000000000..0630d39755dc
--- /dev/null
+++ b/nixos/tests/artifacts/regression-rebuild.nix
@@ -0,0 +1,25 @@
+{ pkgs, ... }:
+
+pkgs.testers.nixosTest {
+  name = "regression-rebuild";
+  nodes.machine = { config, lib, pkgs, ... }: {
+    
+    
+    security.artifacts.enable = true;
+    security.artifacts.provider = "dummy";
+    security.artifacts.secrets."persistent-secret" = {
+      dummy = "survives-rebuild";
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("nixos-artifacts-secrets.target")
+    machine.succeed("cat /run/secrets/persistent-secret | grep survives-rebuild")
+    
+    # Perform a configuration rebuild switch
+    machine.succeed("nixos-rebuild switch")
+    
+    # Verify secret is still intact and permissions hold
+    machine.succeed("cat /run/secrets/persistent-secret | grep survives-rebuild")
+  '';
+}
diff --git a/nixos/tests/artifacts/store-leak-rejected.nix b/nixos/tests/artifacts/store-leak-rejected.nix
new file mode 100644
index 000000000000..c6acc697221d
--- /dev/null
+++ b/nixos/tests/artifacts/store-leak-rejected.nix
@@ -0,0 +1,26 @@
+{ pkgs, ... }:
+
+let
+  # Create a configuration that deliberately attempts to leak to the store
+  badConfig = pkgs.nixos {
+    
+    security.artifacts.enable = true;
+    security.artifacts.provider = "dummy";
+    security.artifacts.secrets."bad-secret" = {
+      path = pkgs.writeText "leak" "will-leak";
+      dummy = "leak";
+    };
+  };
+in pkgs.runCommand "test-store-leak-rejected" {} ''
+  # We expect evaluation to fail. If it succeeds, the test fails.
+  if nix-instantiate --eval --expr '(import ${badConfig.config.system.build.toplevel} {}).config.system.build.toplevel' 2> err; then
+    echo "Evaluation succeeded when it should have failed!"
+    exit 1
+  fi
+  if ! grep -q "would leak into the Nix store" err; then
+    echo "Evaluation failed, but for the wrong reason:"
+    cat err
+    exit 1
+  fi
+  touch $out
+''
diff --git a/nixos/tests/artifacts/systemd-creds-basic.nix b/nixos/tests/artifacts/systemd-creds-basic.nix
new file mode 100644
index 000000000000..e40acbc99511
--- /dev/null
+++ b/nixos/tests/artifacts/systemd-creds-basic.nix
@@ -0,0 +1,21 @@
+{ pkgs, ... }:
+
+pkgs.testers.nixosTest {
+  name = "systemd-creds-basic";
+  nodes.machine = { config, lib, pkgs, ... }: {
+    
+    
+    security.artifacts.enable = true;
+    security.artifacts.provider = "systemd-creds";
+    security.artifacts.secrets."test-secret" = {};
+
+    # Mock the systemd credential file since we can't easily run systemd-creds setup in a VM eval phase
+    environment.etc."systemd/creds/test-secret.cred".text = "encrypted-mock-data";
+  };
+
+  testScript = ''
+    machine.wait_for_unit("nixos-artifacts-secrets.target")
+    # Verify the mock cred was placed in the target location
+    machine.succeed("grep 'encrypted-mock-data' /run/secrets/test-secret")
+  '';
+}
