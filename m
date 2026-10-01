From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kanidm_1_9: remove EOL release
Date: Thu, 01 Oct 2026 19:48:47 +0000
Message-ID: <569150.patch.1c945cb50fa6@nixpkgs.nixlore.dev>
In-Reply-To: <569150@nixpkgs.nixlore.dev>
References: <569150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569150/commits/1c945cb50fa678de28722c940f6aac5c2d43701c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/kanidm/1_9.nix                   |   6 -
 .../1_9/oauth2-basic-secret-modify.patch      | 159 ------------------
 .../1_9/recover-account.patch                 | 128 --------------
 pkgs/top-level/aliases.nix                    |   2 +
 pkgs/top-level/all-packages.nix               |   6 -
 pkgs/top-level/release.nix                    |   2 -
 6 files changed, 2 insertions(+), 301 deletions(-)
 delete mode 100644 pkgs/servers/kanidm/1_9.nix
 delete mode 100644 pkgs/servers/kanidm/provision-patches/1_9/oauth2-basic-secret-modify.patch
 delete mode 100644 pkgs/servers/kanidm/provision-patches/1_9/recover-account.patch

diff --git a/pkgs/servers/kanidm/1_9.nix b/pkgs/servers/kanidm/1_9.nix
deleted file mode 100644
index 330ac479d431..000000000000
--- a/pkgs/servers/kanidm/1_9.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-import ./generic.nix {
-  version = "1.9.4";
-  hash = "sha256-sz4jbnaRU+mUCBwxODMGkKnk9DMAmD6cyPyCbYp6aOQ=";
-  cargoHash = "sha256-1U262qRtYzRTQZLNF027LlCASCvbxmuBvZJpDPnI/vU=";
-  unsupported = true;
-}
diff --git a/pkgs/servers/kanidm/provision-patches/1_9/oauth2-basic-secret-modify.patch b/pkgs/servers/kanidm/provision-patches/1_9/oauth2-basic-secret-modify.patch
deleted file mode 100644
index e109bedcce0a..000000000000
--- a/pkgs/servers/kanidm/provision-patches/1_9/oauth2-basic-secret-modify.patch
+++ /dev/null
@@ -1,159 +0,0 @@
-From 3ba8714f99d57e1434aeed316f6fd9cd115198dc Mon Sep 17 00:00:00 2001
-From: oddlama <oddlama@oddlama.org>
-Date: Sat, 14 Feb 2026 12:23:49 +0100
-Subject: [PATCH 1/2] oauth2 basic secret modify
-
----
- server/core/src/actors/v1_write.rs  | 42 +++++++++++++++++++++++++++++
- server/core/src/https/v1.rs         |  6 ++++-
- server/core/src/https/v1_oauth2.rs  | 29 ++++++++++++++++++++
- server/lib/src/server/migrations.rs | 16 +++++++++++
- 4 files changed, 92 insertions(+), 1 deletion(-)
-
-diff --git a/server/core/src/actors/v1_write.rs b/server/core/src/actors/v1_write.rs
-index 47be2002e..4e3522e1a 100644
---- a/server/core/src/actors/v1_write.rs
-+++ b/server/core/src/actors/v1_write.rs
-@@ -324,6 +324,48 @@ impl QueryServerWriteV1 {
-             .and_then(|_| idms_prox_write.commit().map(|_| ()))
-     }
- 
-+    #[instrument(
-+        level = "info",
-+        skip_all,
-+        fields(uuid = ?eventid)
-+    )]
-+    pub async fn handle_oauth2_basic_secret_write(
-+        &self,
-+        client_auth_info: ClientAuthInfo,
-+        filter: Filter<FilterInvalid>,
-+        new_secret: String,
-+        eventid: Uuid,
-+    ) -> Result<(), OperationError> {
-+        // Given a protoEntry, turn this into a modification set.
-+        let ct = duration_from_epoch_now();
-+        let mut idms_prox_write = self.idms.proxy_write(ct).await?;
-+        let ident = idms_prox_write
-+            .validate_client_auth_info_to_ident(client_auth_info, ct)
-+            .map_err(|e| {
-+                admin_error!(err = ?e, "Invalid identity");
-+                e
-+            })?;
-+
-+        let modlist = ModifyList::new_purge_and_set(
-+            Attribute::OAuth2RsBasicSecret,
-+            Value::SecretValue(new_secret),
-+        );
-+
-+        let mdf =
-+            ModifyEvent::from_internal_parts(ident, &modlist, &filter, &idms_prox_write.qs_write)
-+                .map_err(|e| {
-+                admin_error!(err = ?e, "Failed to begin modify during handle_oauth2_basic_secret_write");
-+                e
-+            })?;
-+
-+        trace!(?mdf, "Begin modify event");
-+
-+        idms_prox_write
-+            .qs_write
-+            .modify(&mdf)
-+            .and_then(|_| idms_prox_write.commit())
-+    }
-+
-     #[instrument(
-         level = "info",
-         skip_all,
-diff --git a/server/core/src/https/v1.rs b/server/core/src/https/v1.rs
-index 97be6d666..33778ae08 100644
---- a/server/core/src/https/v1.rs
-+++ b/server/core/src/https/v1.rs
-@@ -10,7 +10,7 @@ use axum::extract::{Path, State};
- use axum::http::{HeaderMap, HeaderValue};
- use axum::middleware::from_fn;
- use axum::response::{IntoResponse, Response};
--use axum::routing::{delete, get, post, put};
-+use axum::routing::{delete, get, post, put, patch};
- use axum::{Extension, Json, Router};
- use axum_extra::extract::cookie::{Cookie, CookieJar, SameSite};
- use compact_jwt::{Jwk, Jws, JwsSigner};
-@@ -3123,6 +3123,10 @@ pub(crate) fn route_setup(state: ServerState) -> Router<ServerState> {
-             "/v1/oauth2/{rs_name}/_basic_secret",
-             get(super::v1_oauth2::oauth2_id_get_basic_secret),
-         )
-+        .route(
-+            "/v1/oauth2/{rs_name}/_basic_secret",
-+            patch(super::v1_oauth2::oauth2_id_patch_basic_secret),
-+        )
-         .route(
-             "/v1/oauth2/{rs_name}/_scopemap/{group}",
-             post(super::v1_oauth2::oauth2_id_scopemap_post)
-diff --git a/server/core/src/https/v1_oauth2.rs b/server/core/src/https/v1_oauth2.rs
-index c6209c750..16dd3e348 100644
---- a/server/core/src/https/v1_oauth2.rs
-+++ b/server/core/src/https/v1_oauth2.rs
-@@ -151,6 +151,35 @@ pub(crate) async fn oauth2_id_get_basic_secret(
-         .map_err(WebError::from)
- }
- 
-+#[utoipa::path(
-+    patch,
-+    path = "/v1/oauth2/{rs_name}/_basic_secret",
-+    request_body=ProtoEntry,
-+    responses(
-+        DefaultApiResponse,
-+    ),
-+    security(("token_jwt" = [])),
-+    tag = "v1/oauth2",
-+    operation_id = "oauth2_id_patch_basic_secret"
-+)]
-+/// Overwrite the basic secret for a given OAuth2 Resource Server.
-+#[instrument(level = "info", skip(state, new_secret))]
-+pub(crate) async fn oauth2_id_patch_basic_secret(
-+    State(state): State<ServerState>,
-+    Extension(kopid): Extension<KOpId>,
-+    VerifiedClientInformation(client_auth_info): VerifiedClientInformation,
-+    Path(rs_name): Path<String>,
-+    Json(new_secret): Json<String>,
-+) -> Result<Json<()>, WebError> {
-+    let filter = oauth2_id(&rs_name);
-+    state
-+        .qe_w_ref
-+        .handle_oauth2_basic_secret_write(client_auth_info, filter, new_secret, kopid.eventid)
-+        .await
-+        .map(Json::from)
-+        .map_err(WebError::from)
-+}
-+
- #[utoipa::path(
-     patch,
-     path = "/v1/oauth2/{rs_name}",
-diff --git a/server/lib/src/server/migrations.rs b/server/lib/src/server/migrations.rs
-index e5dcdfc04..add51fba5 100644
---- a/server/lib/src/server/migrations.rs
-+++ b/server/lib/src/server/migrations.rs
-@@ -220,6 +220,22 @@ impl QueryServer {
-             reload_required = true;
-         };
- 
-+        // secret provisioning: allow idm_admin to modify OAuth2RsBasicSecret.
-+        write_txn.internal_modify_uuid(
-+            UUID_IDM_ACP_OAUTH2_MANAGE_V1,
-+            &ModifyList::new_append(
-+                Attribute::AcpCreateAttr,
-+                Attribute::OAuth2RsBasicSecret.into(),
-+            ),
-+        )?;
-+        write_txn.internal_modify_uuid(
-+            UUID_IDM_ACP_OAUTH2_MANAGE_V1,
-+            &ModifyList::new_append(
-+                Attribute::AcpModifyPresentAttr,
-+                Attribute::OAuth2RsBasicSecret.into(),
-+            ),
-+        )?;
-+
-         // Execute whatever operations we have batched up and ready to go. This is needed
-         // to preserve ordering of the operations - if we reloaded after a remigrate then
-         // we would have skipped the patch level fix which needs to have occurred *first*.
--- 
-2.52.0
-
diff --git a/pkgs/servers/kanidm/provision-patches/1_9/recover-account.patch b/pkgs/servers/kanidm/provision-patches/1_9/recover-account.patch
deleted file mode 100644
index 25f73d8e2492..000000000000
--- a/pkgs/servers/kanidm/provision-patches/1_9/recover-account.patch
+++ /dev/null
@@ -1,128 +0,0 @@
-From 8db3febfce8057011156e80a371c4312a79be4cc Mon Sep 17 00:00:00 2001
-From: oddlama <oddlama@oddlama.org>
-Date: Sat, 14 Feb 2026 12:27:00 +0100
-Subject: [PATCH 2/2] recover account
-
----
- server/core/src/actors/internal.rs |  5 +++--
- server/core/src/admin.rs           |  6 +++---
- server/daemon/src/main.rs          | 24 +++++++++++++++++++++++-
- server/daemon/src/opt.rs           |  7 +++++++
- 4 files changed, 36 insertions(+), 6 deletions(-)
-
-diff --git a/server/core/src/actors/internal.rs b/server/core/src/actors/internal.rs
-index abcc1b27c..2a63d0e9d 100644
---- a/server/core/src/actors/internal.rs
-+++ b/server/core/src/actors/internal.rs
-@@ -189,17 +189,18 @@ impl QueryServerWriteV1 {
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
-index e00eb0476..175a6f661 100644
---- a/server/core/src/admin.rs
-+++ b/server/core/src/admin.rs
-@@ -23,7 +23,7 @@ pub use kanidm_proto::internal::{
- 
- #[derive(Serialize, Deserialize, Debug)]
- pub enum AdminTaskRequest {
--    RecoverAccount { name: String },
-+    RecoverAccount { name: String, password: Option<String> },
-     DisableAccount { name: String },
-     ShowReplicationCertificate,
-     RenewReplicationCertificate,
-@@ -341,8 +341,8 @@ async fn handle_client(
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
-index 611022a63..0b2f863e4 100644
---- a/server/daemon/src/main.rs
-+++ b/server/daemon/src/main.rs
-@@ -370,11 +370,32 @@ fn check_file_ownership(opt: &KanidmdParser) -> Result<(), ExitCode> {
- 
- async fn scripting_command(cmd: ScriptingCommand, config: Configuration) -> ExitCode {
-     match cmd {
--        ScriptingCommand::RecoverAccount { name } => {
-+        ScriptingCommand::RecoverAccount { name, from_environment } => {
-+            let password = if from_environment {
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
-             submit_admin_req_json(
-                 config.adminbindpath.as_str(),
-                 AdminTaskRequest::RecoverAccount {
-                     name: name.to_owned(),
-+                    password,
-                 },
-             )
-             .await;
-@@ -998,6 +1019,7 @@ async fn kanidm_main(config: Configuration, opt: KanidmdParser) -> ExitCode {
-                 config.adminbindpath.as_str(),
-                 AdminTaskRequest::RecoverAccount {
-                     name: name.to_owned(),
-+                    password: None,
-                 },
-             )
-             .await;
-diff --git a/server/daemon/src/opt.rs b/server/daemon/src/opt.rs
-index ba5d00fc7..f1497f6dc 100644
---- a/server/daemon/src/opt.rs
-+++ b/server/daemon/src/opt.rs
-@@ -128,6 +128,13 @@ enum ScriptingCommand {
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
-     /// Backup
-     Backup {
--- 
-2.52.0
-
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 83be7bfcafd1..845370c27f32 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1277,8 +1277,10 @@ mapAliases {
   kanagawa-gtk-theme = throw "'kanagawa-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   kanidm = throw "'kanidm' alias has been removed. You must use a versioned package, e.g. 'kanidm_1_x'."; # Added 2026-01-29
   kanidm_1_8 = throw "'kanidm_1_8' has been removed as it has reached end of life"; # Added 2026-10-02
+  kanidm_1_9 = throw "'kanidm_1_9' has been removed as it has reached end of life"; # Added 2026-10-02
   kanidmWithSecretProvisioning = throw "'kanidmWithSecretProvisioning' was removed. You must use a versioned package, e.g. 'kanidmWithSecretProvisioning_1_x'."; # Added 2026-04-30
   kanidmWithSecretProvisioning_1_8 = throw "'kanidmWithSecretProvisioning_1_8' has been removed as it has reached end of life"; # Added 2026-10-02
+  kanidmWithSecretProvisioning_1_9 = throw "'kanidmWithSecretProvisioning_1_9' has been removed as it has reached end of life"; # Added 2026-10-02
   kapitano = throw "'kapitano' has been removed, as it is unmaintained upstream"; # Added 2025-10-29
   karing = throw "'karing' has been removed, as it is unmaintained in nixpkgs"; # Added 2026-01-31
   katawa-shoujo = throw "'katawa-shoujo' has been removed, as it bundles insecure Python 2. You may install 'katawa-shoujo-re-engineered' instead, which is an updated version remade by Fleeting Heartbeat Studios."; # Added 2026-03-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43bbb7564e27..f465453be20a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7214,9 +7214,6 @@ with pkgs;
 
   inherit
     ({
-      kanidm_1_9 = callPackage ../servers/kanidm/1_9.nix {
-        kanidmWithSecretProvisioning = kanidmWithSecretProvisioning_1_9;
-      };
       kanidm_1_10 = callPackage ../servers/kanidm/1_10.nix {
         kanidmWithSecretProvisioning = kanidmWithSecretProvisioning_1_10;
       };
@@ -7224,14 +7221,11 @@ with pkgs;
         kanidmWithSecretProvisioning = kanidmWithSecretProvisioning_1_11;
       };
 
-      kanidmWithSecretProvisioning_1_9 = kanidm_1_9.override { enableSecretProvisioning = true; };
       kanidmWithSecretProvisioning_1_10 = kanidm_1_10.override { enableSecretProvisioning = true; };
       kanidmWithSecretProvisioning_1_11 = kanidm_1_11.override { enableSecretProvisioning = true; };
     })
-    kanidm_1_9
     kanidm_1_10
     kanidm_1_11
-    kanidmWithSecretProvisioning_1_9
     kanidmWithSecretProvisioning_1_10
     kanidmWithSecretProvisioning_1_11
     ;
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index c28837d9f445..cabf20b6414b 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -44,8 +44,6 @@
       # so users choosing to allow don't have to rebuild them every time.
       permittedInsecurePackages = [
         "olm-3.2.16" # see PR #347899
-        "kanidm_1_9-1.9.4"
-        "kanidmWithSecretProvisioning_1_9-1.9.4"
         "kanidm_1_10-1.10.5"
         "kanidmWithSecretProvisioning_1_10-1.10.5"
       ];
