From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/85] openclaw: patch to remove update-available dialog
Date: Sun, 24 May 2026 16:41:34 +0000
Message-ID: <523674.patch.5566f9809665@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/5566f9809665c31cb2cf336858841da4636c53df
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openclaw/package.nix          |  1 +
 .../remove-update-available-dialog.patch      | 39 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/op/openclaw/remove-update-available-dialog.patch

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index f5ada9445676..18bbaa6a930e 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -112,6 +112,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   patches = [
     ./skills-in-store.patch
+    ./remove-update-available-dialog.patch
   ];
 
   meta = {
diff --git a/pkgs/by-name/op/openclaw/remove-update-available-dialog.patch b/pkgs/by-name/op/openclaw/remove-update-available-dialog.patch
new file mode 100644
index 000000000000..ebca82c3d8ca
--- /dev/null
+++ b/pkgs/by-name/op/openclaw/remove-update-available-dialog.patch
@@ -0,0 +1,39 @@
+diff --git a/ui/src/ui/app-render.ts b/ui/src/ui/app-render.ts
+index e99624ab96..43989c6660 100644
+--- a/ui/src/ui/app-render.ts
++++ b/ui/src/ui/app-render.ts
+@@ -1595,33 +1595,7 @@ export function renderApp(state: AppViewState) {
+               ${state.updateStatusBanner.text}
+             </div>`
+           : nothing}
+-        ${state.updateAvailable &&
+-        state.updateAvailable.latestVersion !== state.updateAvailable.currentVersion &&
+-        !isUpdateBannerDismissed(state.updateAvailable)
+-          ? html`<div class="update-banner callout danger" role="alert">
+-              <strong>${t("chat.updateAvailable")}</strong> v${state.updateAvailable.latestVersion}
+-              (${t("chat.runningVersion", { version: state.updateAvailable.currentVersion })}).
+-              <button
+-                class="btn btn--sm update-banner__btn"
+-                ?disabled=${state.updateRunning || !state.connected}
+-                @click=${() => runUpdate(state)}
+-              >
+-                ${state.updateRunning ? t("chat.updating") : t("chat.updateNow")}
+-              </button>
+-              <button
+-                class="update-banner__close"
+-                type="button"
+-                title=${t("common.dismiss")}
+-                aria-label=${t("chat.dismissUpdateBanner")}
+-                @click=${() => {
+-                  dismissUpdateBanner(state.updateAvailable);
+-                  state.updateAvailable = null;
+-                }}
+-              >
+-                ${icons.x}
+-              </button>
+-            </div>`
+-          : nothing}
++        ${nothing}
+         ${state.tab === "config"
+           ? nothing
+           : html`<section
