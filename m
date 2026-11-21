From: "DarkAngel" <157209549+DarkAngel-agents@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.nvidia-component-versions: check component version propagation
Date: Sat, 21 Nov 2026 12:19:40 +0000
Message-ID: <591261.patch.8ef240421e6b@nixpkgs.nixlore.dev>
In-Reply-To: <591261@nixpkgs.nixlore.dev>
References: <591261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591261/commits/8ef240421e6b30e01b90f48b5bd99d97da119489
X-GitHub-Login: DarkAngel-agents
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (gpt-6.1-sol)
---
 pkgs/test/default.nix                   |   2 +
 pkgs/test/nvidia-component-versions.nix | 114 ++++++++++++++++++++++++
 2 files changed, 116 insertions(+)
 create mode 100644 pkgs/test/nvidia-component-versions.nix

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index aa956b03fb2d..4a090d68ac50 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -168,6 +168,8 @@ in
 
   kernel-config = callPackage ./kernel.nix { };
 
+  nvidia-component-versions = callPackage ./nvidia-component-versions.nix { };
+
   ld-library-path = callPackage ./ld-library-path { };
 
   cross = recurseIntoAttrs (callPackage ./cross { });
diff --git a/pkgs/test/nvidia-component-versions.nix b/pkgs/test/nvidia-component-versions.nix
new file mode 100644
index 000000000000..eace77f7d6a1
--- /dev/null
+++ b/pkgs/test/nvidia-component-versions.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  linuxPackages,
+  runCommand,
+}:
+
+let
+  inherit (linuxPackages.nvidiaPackages) mkDriver production;
+  version = production.version;
+  settingsVersion = "${version}-settings-test";
+  persistencedVersion = "${version}-persistenced-test";
+
+  # Only evaluate metadata: these synthetic component revisions and hashes must
+  # never be fetched or built. Use the real mkDriver, not a mock of its behavior.
+  driverArgs = {
+    inherit version;
+    sha256_64bit = lib.fakeHash;
+    sha256_aarch64 = lib.fakeHash;
+    openSha256 = lib.fakeHash;
+    settingsSha256 = lib.fakeHash;
+    persistencedSha256 = lib.fakeHash;
+  };
+
+  cases = {
+    Defaults = {
+      overrides = { };
+      settings = version;
+      persistenced = version;
+    };
+    ExplicitNull = {
+      overrides = {
+        settingsVersion = null;
+        persistencedVersion = null;
+      };
+      settings = version;
+      persistenced = version;
+    };
+    SettingsOverride = {
+      overrides = { inherit settingsVersion; };
+      settings = settingsVersion;
+      persistenced = version;
+    };
+    PersistencedOverride = {
+      overrides = { inherit persistencedVersion; };
+      settings = version;
+      persistenced = persistencedVersion;
+    };
+    BothOverrides = {
+      overrides = { inherit settingsVersion persistencedVersion; };
+      settings = settingsVersion;
+      persistenced = persistencedVersion;
+    };
+  };
+
+  # Mirrors may change host or order, but every URL must retain the component
+  # and exact revision. An empty mirror list must not pass vacuously.
+  sourceUsesRevision =
+    component: revision: source:
+    source.urls != [ ]
+    && lib.all (
+      url:
+      lib.hasSuffix "/${component}/archive/${revision}.tar.gz" url
+      || lib.hasSuffix "/${component}/archive/refs/tags/${revision}.tar.gz" url
+      || lib.hasSuffix "/${component}/${component}-${revision}.tar.bz2" url
+    ) source.urls;
+
+  failures = lib.runTests (
+    lib.mapAttrs' (
+      name: case:
+      let
+        driver = mkDriver (driverArgs // case.overrides);
+      in
+      lib.nameValuePair "test${name}" {
+        expr = {
+          settings = driver.settings.version;
+          persistenced = driver.persistenced.version;
+          libXNVCtrl = driver.settings.libXNVCtrl.version;
+          libXNVCtrlSources =
+            sourceUsesRevision "nvidia-settings" case.settings
+              driver.settings.libXNVCtrl.src;
+          settingsSources = sourceUsesRevision "nvidia-settings" case.settings driver.settings.src;
+          persistencedSources =
+            sourceUsesRevision "nvidia-persistenced" case.persistenced
+              driver.persistenced.src;
+        };
+        expected = {
+          inherit (case) settings persistenced;
+          libXNVCtrl = case.settings;
+          libXNVCtrlSources = true;
+          settingsSources = true;
+          persistencedSources = true;
+        };
+      }
+    ) cases
+  );
+in
+
+# This free, hardware-independent test is discoverable by the release jobset.
+# Invoke directly with: nix-build -A tests.nvidia-component-versions
+runCommand "nvidia-component-versions"
+  {
+    meta.platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  }
+  (
+    assert
+      lib.debug.throwTestFailures {
+        inherit failures;
+        description = "NVIDIA component version propagation";
+      } == null;
+    "touch $out"
+  )
