From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] kanidm_1_8: remove EOL release
Date: Thu, 01 Oct 2026 19:48:46 +0000
Message-ID: <569150.patch.d47b6f5c9b0b@nixpkgs.nixlore.dev>
In-Reply-To: <569150@nixpkgs.nixlore.dev>
References: <569150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569150/commits/d47b6f5c9b0b3e3c9b768be297cb6ddf929c4724
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/kanidm/1_8.nix                   |   6 -
 .../1_8/recover-account.patch                 | 122 ------------------
 pkgs/top-level/aliases.nix                    |   2 +
 pkgs/top-level/all-packages.nix               |   6 -
 pkgs/top-level/release.nix                    |   2 -
 5 files changed, 2 insertions(+), 136 deletions(-)
 delete mode 100644 pkgs/servers/kanidm/1_8.nix
 delete mode 100644 pkgs/servers/kanidm/provision-patches/1_8/recover-account.patch

diff --git a/pkgs/servers/kanidm/1_8.nix b/pkgs/servers/kanidm/1_8.nix
deleted file mode 100644
index 27af30550891..000000000000
--- a/pkgs/servers/kanidm/1_8.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-import ./generic.nix {
-  version = "1.8.6";
-  hash = "sha256-+NZs8HHHmWGmlNNymIlbV7E28RiaGLmvtZkCWZJQvMk=";
-  cargoHash = "sha256-NKCQRIxvWAT5saMO85noYZtm7h0OPFhWFqudvkQPYTE=";
-  unsupported = true;
-}
diff --git a/pkgs/servers/kanidm/provision-patches/1_8/recover-account.patch b/pkgs/servers/kanidm/provision-patches/1_8/recover-account.patch
deleted file mode 100644
index 0757b4fbb5d6..000000000000
--- a/pkgs/servers/kanidm/provision-patches/1_8/recover-account.patch
+++ /dev/null
@@ -1,122 +0,0 @@
-From 29dab03201185675d116dd5da6928c6ca3ad30ff Mon Sep 17 00:00:00 2001
-From: oddlama <oddlama@oddlama.org>
-Date: Mon, 10 Nov 2025 20:01:07 +0100
-Subject: [PATCH 2/2] recover account
-
----
- server/core/src/actors/internal.rs |  5 +++--
- server/core/src/admin.rs           |  6 +++---
- server/daemon/src/main.rs          | 23 ++++++++++++++++++++++-
- server/daemon/src/opt.rs           |  7 +++++++
- 4 files changed, 35 insertions(+), 6 deletions(-)
-
-diff --git a/server/core/src/actors/internal.rs b/server/core/src/actors/internal.rs
-index b3708f36d..6a52735fc 100644
---- a/server/core/src/actors/internal.rs
-+++ b/server/core/src/actors/internal.rs
-@@ -186,17 +186,18 @@ impl QueryServerWriteV1 {
- 
-     #[instrument(
-         level = "info",
--        skip(self, eventid),
-+        skip(self, password, eventid),
-         fields(uuid = ?eventid)
-     )]
-     pub(crate) async fn handle_admin_recover_account(
-         &self,
-         name: String,
-+        password: Option<String>,
-         eventid: Uuid,
-     ) -> Result<String, OperationError> {
-         let ct = duration_from_epoch_now();
-         let mut idms_prox_write = self.idms.proxy_write(ct).await?;
--        let pw = idms_prox_write.recover_account(name.as_str(), None)?;
-+        let pw = idms_prox_write.recover_account(name.as_str(), password.as_deref())?;
- 
-         idms_prox_write.commit().map(|()| pw)
-     }
-diff --git a/server/core/src/admin.rs b/server/core/src/admin.rs
-index b74cc90c5..660e3de8f 100644
---- a/server/core/src/admin.rs
-+++ b/server/core/src/admin.rs
-@@ -24,7 +24,7 @@ pub use kanidm_proto::internal::{
- 
- #[derive(Serialize, Deserialize, Debug)]
- pub enum AdminTaskRequest {
--    RecoverAccount { name: String },
-+    RecoverAccount { name: String, password: Option<String> },
-     DisableAccount { name: String },
-     ShowReplicationCertificate,
-     RenewReplicationCertificate,
-@@ -334,8 +334,8 @@ async fn handle_client(
- 
-         let resp = async {
-             match req {
--                AdminTaskRequest::RecoverAccount { name } => {
--                    match server_rw.handle_admin_recover_account(name, eventid).await {
-+                AdminTaskRequest::RecoverAccount { name, password } => {
-+                    match server_rw.handle_admin_recover_account(name, password, eventid).await {
-                         Ok(password) => AdminTaskResponse::RecoverAccount { password },
-                         Err(e) => {
-                             error!(err = ?e, "error during recover-account");
-diff --git a/server/daemon/src/main.rs b/server/daemon/src/main.rs
-index 2ad7830cc..52fa8d2d9 100644
---- a/server/daemon/src/main.rs
-+++ b/server/daemon/src/main.rs
-@@ -832,13 +832,34 @@ async fn kanidm_main(config: Configuration, opt: KanidmdParser) -> ExitCode {
-                 .await;
-             }
-         }
--        KanidmdOpt::RecoverAccount { name } => {
-+        KanidmdOpt::RecoverAccount { name, from_environment } => {
-             info!("Running account recovery ...");
-             let output_mode: ConsoleOutputMode = opt.output_mode.into();
-+            let password = if *from_environment {
-+                match std::env::var("KANIDM_RECOVER_ACCOUNT_PASSWORD_FILE") {
-+                    Ok(path) => match tokio::fs::read_to_string(&path).await {
-+                        Ok(contents) => Some(contents),
-+                        Err(e) => {
-+                            error!("Failed to read password file '{}': {}", path, e);
-+                            return ExitCode::FAILURE;
-+                        }
-+                    },
-+                    Err(_) => match std::env::var("KANIDM_RECOVER_ACCOUNT_PASSWORD") {
-+                        Ok(val) => Some(val),
-+                        Err(_) => {
-+                            error!("Neither KANIDM_RECOVER_ACCOUNT_PASSWORD_FILE nor KANIDM_RECOVER_ACCOUNT_PASSWORD was set");
-+                            return ExitCode::FAILURE;
-+                        }
-+                    }
-+                }
-+            } else {
-+                None
-+            };
-             submit_admin_req(
-                 config.adminbindpath.as_str(),
-                 AdminTaskRequest::RecoverAccount {
-                     name: name.to_owned(),
-+                    password,
-                 },
-                 output_mode,
-             )
-diff --git a/server/daemon/src/opt.rs b/server/daemon/src/opt.rs
-index 05c5b9fb3..834b8f9cf 100644
---- a/server/daemon/src/opt.rs
-+++ b/server/daemon/src/opt.rs
-@@ -158,6 +158,13 @@ enum KanidmdOpt {
-         #[clap(value_parser)]
-         /// The account name to recover credentials for.
-         name: String,
-+        /// Use a password given via an environment variable.
-+        /// - `KANIDM_RECOVER_ACCOUNT_PASSWORD_FILE` takes precedence and reads the desired
-+        ///    password from the given file
-+        /// - `KANIDM_RECOVER_ACCOUNT_PASSWORD` directly takes a
-+        ///    password - beware that this will leave the password in the environment
-+        #[clap(long = "from-environment")]
-+        from_environment: bool,
-     },
-     #[clap(name = "disable-account")]
-     /// Disable an account so that it can not be used. This can be reset with `recover-account`.
--- 
-2.51.0
-
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 16cbefa6e4ff..83be7bfcafd1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1276,7 +1276,9 @@ mapAliases {
   kak-lsp = throw "'kak-lsp' has been renamed to/replaced by 'kakoune-lsp'"; # Converted to throw 2025-10-27
   kanagawa-gtk-theme = throw "'kanagawa-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   kanidm = throw "'kanidm' alias has been removed. You must use a versioned package, e.g. 'kanidm_1_x'."; # Added 2026-01-29
+  kanidm_1_8 = throw "'kanidm_1_8' has been removed as it has reached end of life"; # Added 2026-10-02
   kanidmWithSecretProvisioning = throw "'kanidmWithSecretProvisioning' was removed. You must use a versioned package, e.g. 'kanidmWithSecretProvisioning_1_x'."; # Added 2026-04-30
+  kanidmWithSecretProvisioning_1_8 = throw "'kanidmWithSecretProvisioning_1_8' has been removed as it has reached end of life"; # Added 2026-10-02
   kapitano = throw "'kapitano' has been removed, as it is unmaintained upstream"; # Added 2025-10-29
   karing = throw "'karing' has been removed, as it is unmaintained in nixpkgs"; # Added 2026-01-31
   katawa-shoujo = throw "'katawa-shoujo' has been removed, as it bundles insecure Python 2. You may install 'katawa-shoujo-re-engineered' instead, which is an updated version remade by Fleeting Heartbeat Studios."; # Added 2026-03-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58ebdc769f81..43bbb7564e27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7214,9 +7214,6 @@ with pkgs;
 
   inherit
     ({
-      kanidm_1_8 = callPackage ../servers/kanidm/1_8.nix {
-        kanidmWithSecretProvisioning = kanidmWithSecretProvisioning_1_8;
-      };
       kanidm_1_9 = callPackage ../servers/kanidm/1_9.nix {
         kanidmWithSecretProvisioning = kanidmWithSecretProvisioning_1_9;
       };
@@ -7227,16 +7224,13 @@ with pkgs;
         kanidmWithSecretProvisioning = kanidmWithSecretProvisioning_1_11;
       };
 
-      kanidmWithSecretProvisioning_1_8 = kanidm_1_8.override { enableSecretProvisioning = true; };
       kanidmWithSecretProvisioning_1_9 = kanidm_1_9.override { enableSecretProvisioning = true; };
       kanidmWithSecretProvisioning_1_10 = kanidm_1_10.override { enableSecretProvisioning = true; };
       kanidmWithSecretProvisioning_1_11 = kanidm_1_11.override { enableSecretProvisioning = true; };
     })
-    kanidm_1_8
     kanidm_1_9
     kanidm_1_10
     kanidm_1_11
-    kanidmWithSecretProvisioning_1_8
     kanidmWithSecretProvisioning_1_9
     kanidmWithSecretProvisioning_1_10
     kanidmWithSecretProvisioning_1_11
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index eae7f1ac1f72..c28837d9f445 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -44,8 +44,6 @@
       # so users choosing to allow don't have to rebuild them every time.
       permittedInsecurePackages = [
         "olm-3.2.16" # see PR #347899
-        "kanidm_1_8-1.8.6"
-        "kanidmWithSecretProvisioning_1_8-1.8.6"
         "kanidm_1_9-1.9.4"
         "kanidmWithSecretProvisioning_1_9-1.9.4"
         "kanidm_1_10-1.10.5"
