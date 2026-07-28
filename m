From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {lixPackageSets.*.,}npb: init at 0-unstable-2026-07-27
Date: Tue, 28 Jul 2026 19:00:35 +0000
Message-ID: <546792.patch.004056d165e3@nixpkgs.nixlore.dev>
In-Reply-To: <546792@nixpkgs.nixlore.dev>
References: <546792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546792/commits/004056d165e3138a95ce45c813385754919003a7
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/samestep/npb

Split into wrapped and unwrapped to prevent a full rust rebuild for any
of the lix variants

Assisted-by: nix-init
---
 pkgs/by-name/np/npb-unwrapped/package.nix     | 74 +++++++++++++++++++
 pkgs/by-name/np/npb/package.nix               | 46 ++++++++++++
 pkgs/tools/package-management/lix/default.nix |  6 ++
 3 files changed, 126 insertions(+)
 create mode 100644 pkgs/by-name/np/npb-unwrapped/package.nix
 create mode 100644 pkgs/by-name/np/npb/package.nix

diff --git a/pkgs/by-name/np/npb-unwrapped/package.nix b/pkgs/by-name/np/npb-unwrapped/package.nix
new file mode 100644
index 000000000000..95366fbc0be0
--- /dev/null
+++ b/pkgs/by-name/np/npb-unwrapped/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  testers,
+
+  sqlite,
+  zstd,
+
+  git,
+  perl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "npb-unwrapped";
+  version = "0-unstable-2026-07-27";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "samestep";
+    repo = "npb";
+    rev = "72ff3daa65418c74e953b26b7dd54e783961d721";
+    hash = "sha256-c4AVr/JczA+Q6C0PUT/iLl6jg+/ksPvjxAIYZyCGSrM=";
+  };
+
+  cargoHash = "sha256-ZFxkuhHLhZVmW6HJW6uzOFwm/VTLADJ5O/W9V2z634A=";
+
+  nativeBuildInputs = [
+    perl
+    pkg-config
+  ];
+
+  nativeCheckInputs = [ git ];
+
+  buildInputs = [
+    sqlite
+    zstd
+  ];
+
+  env = {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+    NPB_REV =
+      if finalAttrs.src.tag != null then
+        finalAttrs.src.tag
+      else if finalAttrs.src.rev != null then
+        finalAttrs.src.rev
+      else
+        "main";
+  };
+
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      version = "https://github.com/samestep/npb/tree/${finalAttrs.env.NPB_REV}";
+    };
+  };
+
+  meta = {
+    description = "Nixpkgs build outcome diff CLI";
+    homepage = "https://github.com/samestep/npb";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      samestep
+      dtomvan
+    ];
+    mainProgram = "npb";
+  };
+})
diff --git a/pkgs/by-name/np/npb/package.nix b/pkgs/by-name/np/npb/package.nix
new file mode 100644
index 000000000000..e86e7ebd5527
--- /dev/null
+++ b/pkgs/by-name/np/npb/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  symlinkJoin,
+  makeWrapper,
+  npb-unwrapped,
+
+  git,
+  nix,
+  nix-eval-jobs,
+  nix-output-monitor,
+}:
+symlinkJoin (finalAttrs: {
+  pname = "npb";
+  inherit (npb-unwrapped) version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  paths = [ npb-unwrapped ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/npb \
+      --prefix PATH : "${lib.makeBinPath finalAttrs.passthru.runtimeDeps}"
+  '';
+
+  passthru = {
+    runtimeDeps = [
+      nix
+      nix-eval-jobs
+      nix-output-monitor
+      git
+    ];
+  };
+
+  meta = {
+    inherit (npb-unwrapped.meta)
+      description
+      homepage
+      license
+      maintainers
+      mainProgram
+      ;
+  };
+})
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 392320cb4d02..0563dd4ec51d 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -29,6 +29,7 @@
   colmena,
   nix-update,
   nix-init,
+  npb,
   nurl,
 
   storeDir ? "/nix/store",
@@ -164,6 +165,11 @@ let
             inherit (self) nurl;
           };
 
+          npb = npb.override {
+            nix = self.lix;
+            inherit (self) nix-eval-jobs;
+          };
+
           nurl = nurl.override {
             nix = self.lix;
           };
