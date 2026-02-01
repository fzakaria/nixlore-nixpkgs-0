From: "tsandrini" <t@tsandrini.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] listmonk: fix missing email-builder
Date: Sun, 01 Feb 2026 13:52:23 +0000
Message-ID: <485939.patch.98203414bdd8@nixpkgs.nixlore.dev>
In-Reply-To: <485939@nixpkgs.nixlore.dev>
References: <485939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485939/commits/98203414bdd84a025ab5bf65bee73d5853adc07c
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/listmonk/email-builder.nix | 37 ++++++++++++++++++++++
 pkgs/by-name/li/listmonk/package.nix       |  4 +++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/li/listmonk/email-builder.nix

diff --git a/pkgs/by-name/li/listmonk/email-builder.nix b/pkgs/by-name/li/listmonk/email-builder.nix
new file mode 100644
index 000000000000..50715aff28cf
--- /dev/null
+++ b/pkgs/by-name/li/listmonk/email-builder.nix
@@ -0,0 +1,37 @@
+{
+  stdenv,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  nodejs,
+  src,
+  version,
+  meta,
+}:
+
+stdenv.mkDerivation {
+  pname = "listmonk-email-builder";
+  inherit version;
+
+  src = "${src}/frontend/email-builder";
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${src}/frontend/email-builder/yarn.lock";
+    hash = "sha256-glt7tMfP3x0Mr/hFG1t6TfwVJ+yZ551jeZK2UPIKI8g=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    nodejs
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -R dist/* $out
+    runHook postInstall
+  '';
+
+  inherit meta;
+}
diff --git a/pkgs/by-name/li/listmonk/package.nix b/pkgs/by-name/li/listmonk/package.nix
index 21df027a9076..d43306c0f926 100644
--- a/pkgs/by-name/li/listmonk/package.nix
+++ b/pkgs/by-name/li/listmonk/package.nix
@@ -49,6 +49,7 @@ buildGoModule (finalAttrs: {
         "${finalAttrs.passthru.frontend}/altcha.umd.js:/public/static/altcha.umd.js"
         "static/email-templates"
         "${finalAttrs.passthru.frontend}/admin:/admin"
+        "${finalAttrs.passthru.email-builder}:/admin/static/email-builder"
         "i18n:/i18n"
       ];
     in
@@ -59,11 +60,14 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     frontend = callPackage ./frontend.nix { inherit (finalAttrs) meta version src; };
+    email-builder = callPackage ./email-builder.nix { inherit (finalAttrs) meta version src; };
     tests = { inherit (nixosTests) listmonk; };
     updateScript = nix-update-script {
       extraArgs = [
         "-s"
         "frontend"
+        "-s"
+        "email-builder"
       ];
     };
   };
