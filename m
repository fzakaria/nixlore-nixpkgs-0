From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/30] nixos/tests/contracts: add chaining test
Date: Fri, 03 Apr 2026 16:53:55 +0000
Message-ID: <506343.patch.46b17da5bcd6@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/46b17da5bcd6c131e086aa407353b4ef0f475372
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A provider of one contract type can also be a consumer of a different contract type.
The test defines a `databaseConnection` contract type.
`pgProvider` fulfills its requests, and requests a credential file with the `fileSecrets` contract.
The connection string contains the path of the credential file.
The test reads the file at that path, thus it checks the full chain at run time.

The manual now describes chaining, and tells that a configuration can define a contract type in `contractTypes`.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 nixos/doc/manual/development/contracts.md |  30 ++++++
 nixos/doc/manual/redirects.json           |   3 +
 nixos/tests/contracts/chaining.nix        | 111 ++++++++++++++++++++++
 nixos/tests/contracts/default.nix         |   1 +
 4 files changed, 145 insertions(+)
 create mode 100644 nixos/tests/contracts/chaining.nix

diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index 4c6ad6857087..d292ed2d450e 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -203,6 +203,7 @@ For each contract type, [](#opt-contracts) has an option with its `meta.descript
 The type of a contract type is `lib.contract.definitionType`.
 
 To add a contract type, write its `meta` and `interface` in a new file in `lib/contracts/definitions`, and add that file to `lib/contracts/definitions/default.nix`.
+A configuration can also define a contract type in `contractTypes`, for example to use it in a test.
 
 The routing module is `lib.contract.module`.
 It does not depend on NixOS, so other module systems can also import it.
@@ -316,6 +317,35 @@ To send one entry to a different provider, set `instances` at the path of the en
 To connect one entry manually, as in [](#contracts-connect), set `instances` at the path of the entry to `null`.
 Then no provider gets the request of that entry from `providerRequests`, and `results` at that path is not available.
 
+## Chain contracts {#contracts-chaining}
+
+A provider of one contract type can also be a consumer of a different contract type.
+For example, a provider of database connections can request a file secret for its password, and put the path of the file in each connection string:
+
+```nix
+{ config, lib, ... }:
+let
+  credential = config.contracts.fileSecrets.results.pgProvider.credential;
+in
+{
+  options.services.pgProvider.databaseConnection = lib.mkOption {
+    type = config.contractTypes.databaseConnection.mkProviderType {
+      fulfill = request: {
+        connectionString = "postgresql:///${request.dbName}?password_file=${credential.path}";
+      };
+    };
+  };
+
+  config.contracts.fileSecrets.want.pgProvider.credential.request = {
+    owner = "postgres";
+    group = "postgres";
+  };
+}
+```
+
+The module system evaluates options lazily, thus the order of the modules has no effect.
+If a response depends on itself, the evaluation fails with infinite recursion.
+
 ## Rename a request option {#contracts-rename-request}
 
 To rename an option of `request`, add a module with an alias to `requestAliases` of the contract type.
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index af9314f8b314..b71e220fddd8 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -376,6 +376,9 @@
   "contracts-routing": [
     "index.html#contracts-routing"
   ],
+  "contracts-chaining": [
+    "index.html#contracts-chaining"
+  ],
   "contracts-rename-request": [
     "index.html#contracts-rename-request"
   ],
diff --git a/nixos/tests/contracts/chaining.nix b/nixos/tests/contracts/chaining.nix
new file mode 100644
index 000000000000..cc279ca5c871
--- /dev/null
+++ b/nixos/tests/contracts/chaining.nix
@@ -0,0 +1,111 @@
+# A provider of one contract type can be a consumer of another contract type.
+#
+# - `webapp` requests a database connection with the `databaseConnection` contract.
+# - `pgProvider` fulfills `databaseConnection` requests,
+#   and requests a credential file with the `fileSecrets` contract.
+#   The connection string contains the path of the credential file.
+# - `hardcoded-secret` fulfills `fileSecrets` requests.
+#
+# The module system evaluates the chain lazily, thus the order of the modules has no effect.
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  name = "contracts-chaining";
+
+  nodes.machine =
+    { config, options, ... }:
+    let
+      inherit (config.contractTypes) databaseConnection;
+      credential = config.contracts.fileSecrets.results.pgProvider.credential;
+    in
+    {
+      # The consumer `webapp`.
+      options.services.webapp.db = mkOption {
+        description = "Database connection of `webapp`.";
+        default = { };
+        type = databaseConnection.mkContract {
+          request.dbName.default = "webappdb";
+        };
+      };
+
+      # The provider `pgProvider`.
+      options.services.pgProvider.databaseConnection = mkOption {
+        description = "Database connections that `pgProvider` fulfills.";
+        type = databaseConnection.mkProviderType {
+          fulfill = request: {
+            connectionString = "postgresql:///${request.dbName}?password_file=${credential.path}";
+          };
+        };
+      };
+
+      config = {
+        # The database connection contract type, for this test only.
+        contractTypes.databaseConnection = {
+          meta = {
+            description = "A consumer requests a database, and a provider gives a connection string.";
+            maintainers = [ lib.maintainers.kiara ];
+          };
+          interface = {
+            options = {
+              request = mkOption {
+                description = "Request of the database connection contract.";
+                type = types.submodule {
+                  options.dbName = mkOption {
+                    description = "Name of the database.";
+                    type = types.str;
+                  };
+                };
+              };
+              response = mkOption {
+                description = "Response of the database connection contract.";
+                type = types.submodule {
+                  options.connectionString = mkOption {
+                    description = "Connection string of the database.";
+                    type = types.str;
+                  };
+                };
+              };
+            };
+          };
+        };
+
+        contracts.databaseConnection.want.webapp.db = {
+          inherit (config.services.webapp.db) request;
+        };
+        services.webapp.db.response = config.contracts.databaseConnection.results.webapp.db;
+        environment.etc."webapp/connection".text = config.services.webapp.db.response.connectionString;
+
+        services.pgProvider.databaseConnection =
+          config.contracts.databaseConnection.providerRequests.pgProvider;
+        contracts.databaseConnection.providers.pgProvider.module = options.services.pgProvider;
+        contracts.databaseConnection.defaultProvider =
+          config.contracts.databaseConnection.providers.pgProvider;
+
+        # `pgProvider` is also a consumer of a file secret.
+        contracts.fileSecrets.want.pgProvider.credential.request = {
+          owner = "root";
+          group = "root";
+        };
+
+        contracts.fileSecrets.defaultProvider = config.contracts.fileSecrets.providers.hardcoded-secret;
+        testing.hardcoded-secret.fileSecrets.pgProvider.credential.providerOptions.content =
+          "s3cret-db-password";
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+
+    connection = machine.succeed("cat /etc/webapp/connection").strip()
+    expected = "postgresql:///webappdb?password_file=/run/hardcodedsecrets/pgProvider/credential"
+    assert connection == expected, f"Connection string should be '{expected}' but got '{connection}'"
+
+    password_file = connection.split("password_file=", 1)[1]
+    content = machine.succeed(f"cat {password_file}").strip()
+    assert content == "s3cret-db-password", f"Credential should be 's3cret-db-password' but got '{content}'"
+  '';
+
+  meta.maintainers = with lib.maintainers; [ kiara ];
+}
diff --git a/nixos/tests/contracts/default.nix b/nixos/tests/contracts/default.nix
index 657ca314887b..02b6d6619f31 100644
--- a/nixos/tests/contracts/default.nix
+++ b/nixos/tests/contracts/default.nix
@@ -1,5 +1,6 @@
 { runTest }:
 {
+  chaining = runTest ./chaining.nix;
   filesecrets-hardcoded-secret = runTest ./filesecrets/hardcoded-secret.nix;
   filesecrets-hardcoded-secret-userborn = runTest ./filesecrets/hardcoded-secret-userborn.nix;
 }
