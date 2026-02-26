From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quantframe: 1.5.9 -> 1.6.14, fix build
Date: Thu, 26 Feb 2026 19:02:06 +0000
Message-ID: <494455.patch.8c94253f724d@nixpkgs.nixlore.dev>
In-Reply-To: <494455@nixpkgs.nixlore.dev>
References: <494455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494455/commits/8c94253f724d7961958a53fca695d0e7b02827d0
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../quantframe/0001-disable-telemetry.patch   | 194 +++---------------
 pkgs/by-name/qu/quantframe/package.nix        |  13 +-
 2 files changed, 40 insertions(+), 167 deletions(-)

diff --git a/pkgs/by-name/qu/quantframe/0001-disable-telemetry.patch b/pkgs/by-name/qu/quantframe/0001-disable-telemetry.patch
index e83e4e5c84c1..7054e9eaa6af 100644
--- a/pkgs/by-name/qu/quantframe/0001-disable-telemetry.patch
+++ b/pkgs/by-name/qu/quantframe/0001-disable-telemetry.patch
@@ -1,164 +1,34 @@
-diff --git a/src-tauri/src/qf_client/modules/analytics.rs b/src-tauri/src/qf_client/modules/analytics.rs
-index f68e185..355723e 100644
---- a/src-tauri/src/qf_client/modules/analytics.rs
-+++ b/src-tauri/src/qf_client/modules/analytics.rs
-@@ -37,7 +37,7 @@ impl AnalyticsModule {
-             current_page: "home".to_string(),
-             component: "Analytics".to_string(),
-             is_init: false,
--            send_metrics: true,
-+            send_metrics: false,
-             last_user_activity: Arc::new(Mutex::new(Instant::now())),
-             metricAndLabelPairsScheduledToSend: vec![],
-         }
-@@ -77,90 +77,7 @@ impl AnalyticsModule {
+diff --git i/src-tauri/qf_api/src/endpoints/analytics.rs w/src-tauri/qf_api/src/endpoints/analytics.rs
+index b7ea607..10fb0bf 100644
+--- i/src-tauri/qf_api/src/endpoints/analytics.rs
++++ w/src-tauri/qf_api/src/endpoints/analytics.rs
+@@ -51,6 +51,7 @@ impl AnalyticsRoute {
      }
-     pub fn init(&mut self) -> Result<(), AppError> {
-         let app = states::app_state()?;
--        if self.is_init {
--            return Ok(());
--        }
--        self.is_init = true;
--        self.update_state();
--
--        let is_first_install = app.is_first_install.clone();
--        tauri::async_runtime::spawn({
--            async move {
--                // Create a new instance of the QFClient and store it in the app state
--                let qf = states::qf_client().expect("Failed to get qf client");
--
--                // Create Timer for sending metrics
--                let mut last_metric_time = Instant::now();
--
--                if is_first_install {
--                    qf.analytics()
--                        .metricAndLabelPairsScheduledToSend
--                        .push(HashMap::from([(
--                            "First_Install".to_string(),
--                            "true".to_string(),
--                        )]));
--                }
--                loop {
--                    let send_metrics = qf.analytics().send_metrics;
--                    if !send_metrics {
--                        tokio::time::sleep(std::time::Duration::from_secs(60)).await;
--                        continue;
--                    }
--
--                    if last_metric_time.elapsed() < Duration::from_secs(15)
--                        || !qf.analytics().is_user_active()
--                    {
--                        tokio::time::sleep(std::time::Duration::from_secs(5)).await;
--                        continue;
--                    }
--
--                    if last_metric_time.elapsed() < Duration::from_secs(60)
--                        && !qf.analytics().is_user_active()
--                    {
--                        tokio::time::sleep(std::time::Duration::from_secs(5)).await;
--                        continue;
--                    }
--
--                    last_metric_time = Instant::now();
--                    // logger::info_con(
--                    //     &qf.analytics().get_component("TrySendAnalytics"),
--                    //     "Sending user activity",
--                    // );
--                    match qf
--                        .analytics()
--                        .try_send_analytics(
--                            "users/metrics/periodic",
--                            3,
--                            json!(qf.analytics().metricAndLabelPairsScheduledToSend),
--                        )
--                        .await
--                    {
--                        Ok(_) => {
--                            qf.analytics().clear_metrics();
--                        }
--                        Err(e) => {
--                            if e.cause().contains("Unauthorized")
--                                || e.cause().contains("Banned")
--                                || e.cause().contains("WFMBanned")
--                            {
--                                error::create_log_file("analytics.log", &e);
--                                break;
--                            } else if e.cause().contains("429") {
--                                logger::info(
--                                    &qf.analytics().get_component("TrySendAnalytics"),
--                                    "Rate limit reached, waiting for 60 seconds",
--                                    LoggerOptions::default(),
--                                );
--                                tokio::time::sleep(std::time::Duration::from_secs(60)).await;
--                                continue;
--                            }
--                            error::create_log_file("analytics.log", &e);
--                        }
--                    };
--                }
--                qf.analytics().is_init = false;
--            }
--        });
-+        self.is_init = false;
-         Ok(())
-     }
-     pub fn set_send_metrics(&mut self, send_metrics: bool) {
-@@ -173,45 +90,6 @@ impl AnalyticsModule {
-         mut retry_count: i64,
-         data: Value,
-     ) -> Result<(), AppError> {
--        let mut parameters: Vec<String> = vec![];
--        if self.is_user_active() {
--            parameters.push(format!("Active_Page={}", self.current_page));
--        }
--
--        while retry_count >= 0 {
--            let err = match self
--                .client
--                .post::<Value>(
--                    format!("{}?{}", url, parameters.join("&")).as_str(),
--                    data.clone(),
--                )
--                .await
--            {
--                Ok(ApiResult::Success(_, _)) => {
--                    return Ok(());
--                }
--                Ok(ApiResult::Error(e, _headers)) => AppError::new_api(
--                    &self.get_component("TrySendAnalytics"),
--                    e,
--                    eyre!("Failed to send analytics"),
--                    LogLevel::Error,
--                ),
--                Err(e) => e,
--            };
--            if retry_count == 0 {
--                return Err(err);
--            }
--            retry_count -= 1;
--            logger::warning(
--                &self.get_component("TrySendAnalytics"),
--                &format!(
--                    "Failed to send analytics, retrying in 5 seconds, retries left: {}",
--                    retry_count
--                ),
--                LoggerOptions::default(),
--            );
--            tokio::time::sleep(std::time::Duration::from_secs(5)).await;
--        }
-         Ok(())
-     }
- }
-diff --git a/src/contexts/app.context.tsx b/src/contexts/app.context.tsx
-index 7897db9..1945ab9 100644
---- a/src/contexts/app.context.tsx
-+++ b/src/contexts/app.context.tsx
-@@ -160,7 +160,7 @@ export function AppContextProvider({ children }: AppContextProviderProps) {
-       const id = context.substring(start, end);
  
-       console.log("OpenTos", settings?.tos_uuid, id);
--      if (id == settings?.tos_uuid) return;
-+      if (true) return;
-       modals.open({
-         title: useTranslateModals("tos.title"),
-         size: "100%",
+     pub fn start(self: Arc<Self>) -> Result<(), ApiError> {
++        return Ok(());
+         let mut stop = self._stop.lock().unwrap();
+         *stop = false;
+         tokio::spawn({
+diff --git i/src/contexts/app.context.tsx w/src/contexts/app.context.tsx
+index 26d09d0..4cc687f 100644
+--- i/src/contexts/app.context.tsx
++++ w/src/contexts/app.context.tsx
+@@ -116,7 +116,7 @@ export function AppContextProvider({ children }: AppContextProviderProps) {
+     });
+   };
+ 
+-  const checkForTosUpdates = async (info: TauriTypes.AppInfo) => {
++  const checkForTosUpdates = async (_info: TauriTypes.AppInfo) => {
+     const resourcePath = await resolveResource("resources/tos.md");
+     const context = await readTextFile(resourcePath);
+     // Get Text Between <ID</ID>
+@@ -124,7 +124,7 @@ export function AppContextProvider({ children }: AppContextProviderProps) {
+     const end = context.indexOf("</ID>");
+     const id = context.substring(start, end);
+ 
+-    if (id == info?.tos_uuid) return;
++    if (true) return;
+     const modalId = modals.open({
+       title: useTranslateComponent("modals.tos.title", { version: id }),
+       withCloseButton: false,
diff --git a/pkgs/by-name/qu/quantframe/package.nix b/pkgs/by-name/qu/quantframe/package.nix
index 8d1723c656a7..0813b6ad7771 100644
--- a/pkgs/by-name/qu/quantframe/package.nix
+++ b/pkgs/by-name/qu/quantframe/package.nix
@@ -19,13 +19,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "quantframe";
-  version = "1.5.9";
+  version = "1.6.14";
 
   src = fetchFromGitHub {
     owner = "Kenya-DK";
     repo = "quantframe-react";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jrGDgK/Z9oLSvtFfC+uIs0vj4Nku4Sp/bdR1MX/SK2E=";
+    hash = "sha256-zRJYlf9eucNcTcVn5D3lt7vYLpzFXmwJy2Srow8eLdk=";
   };
 
   postPatch = ''
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
 
     substituteInPlace src-tauri/tauri.conf.json \
-      --replace-fail '"createUpdaterArtifacts": "v1Compatible"' '"createUpdaterArtifacts": false'
+      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false'
   '';
 
   patches = [ ./0001-disable-telemetry.patch ];
@@ -42,10 +42,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_9;
     fetcherVersion = 3;
-    hash = "sha256-2p5o611IQCDk/rzlPSjtigdTCBvkzbpnysuR2GaKdg8=";
+    hash = "sha256-LlOL+hTWS+9DHEmaSmYnnPlvB/Ya30lOh9y/+MzfvyA=";
   };
 
-  cargoHash = "sha256-0IgQK0jMVN6u5i4lBKK8njbMyRQCLguTdDcSBnFnyso=";
+  cargoHash = "sha256-Bet6ve5OiQiMxiovvUbGSWTH1bnB+6Dsqbr1z2Pk+Kw=";
 
   nativeBuildInputs = [
     cargo-tauri.hook
@@ -68,6 +68,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
+  # Upstream ships mismatched NPM/Rust Tauri package versions (e.g., tauri v2.6.2 vs @tauri-apps/api v2.0.0)
+  tauriBuildFlags = [ "--ignore-version-mismatches" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
