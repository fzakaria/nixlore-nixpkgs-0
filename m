From: "Tom Pansino" <2768420+tpansino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keepingyouawake: init at 1.6.8
Date: Fri, 28 Aug 2026 06:52:26 +0000
Message-ID: <557266.patch.4c4569d7e837@nixpkgs.nixlore.dev>
In-Reply-To: <557266@nixpkgs.nixlore.dev>
References: <557266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557266/commits/4c4569d7e837c590e4df520fbf053a6f30823b8c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-5)
(cherry picked from commit c9cef70e972d1a32f7eb0073660aaa3f68428696)
---
 maintainers/maintainer-list.nix             | 10 ++---
 pkgs/by-name/ke/keepingyouawake/package.nix | 45 +++++++++++++++++++++
 2 files changed, 50 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/ke/keepingyouawake/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 57c2f89f512b..b951648cc723 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28240,16 +28240,16 @@
     githubId = 47905926;
     name = "toyboot4e";
   };
-  tphanir = {
-    github = "tphanir";
-    name = "phani";
-    githubId = 125972587;
-  };
   tpansino = {
     name = "Tom Pansino";
     github = "tpansino";
     githubId = 2768420;
   };
+  tphanir = {
+    github = "tphanir";
+    name = "phani";
+    githubId = 125972587;
+  };
   tpw_rules = {
     name = "Thomas Watson";
     email = "twatson52@icloud.com";
diff --git a/pkgs/by-name/ke/keepingyouawake/package.nix b/pkgs/by-name/ke/keepingyouawake/package.nix
new file mode 100644
index 000000000000..d2f38ba080ac
--- /dev/null
+++ b/pkgs/by-name/ke/keepingyouawake/package.nix
@@ -0,0 +1,45 @@
+{
+  fetchurl,
+  lib,
+  nix-update-script,
+  stdenvNoCC,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "keepingyouawake";
+  version = "1.6.8";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/newmarcel/KeepingYouAwake/releases/download/${finalAttrs.version}/KeepingYouAwake-${finalAttrs.version}.zip";
+    hash = "sha256-gAGhSbRJDACP2sGYmLzpkC1RbEqmQSp+sPmjdEOxXGs=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -r KeepingYouAwake.app "$out/Applications/"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
+  meta = {
+    changelog = "https://github.com/newmarcel/KeepingYouAwake/releases/tag/${finalAttrs.version}";
+    description = "Menu bar utility that prevents macOS from going to sleep";
+    homepage = "https://keepingyouawake.app/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tpansino ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
