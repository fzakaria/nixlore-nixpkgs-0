From: "KristijanZic" <kristijan.zic@10x.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linecast: init at 2.1.0
Date: Sat, 29 Aug 2026 13:57:05 +0000
Message-ID: <557699.patch.534e59b7a091@nixpkgs.nixlore.dev>
In-Reply-To: <557699@nixpkgs.nixlore.dev>
References: <557699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557699/commits/534e59b7a0914d8aa44144a1747a280f90305067
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: onelocked <180497738+onelocked@users.noreply.github.com>
---
 pkgs/by-name/li/linecast/package.nix | 72 ++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/li/linecast/package.nix

diff --git a/pkgs/by-name/li/linecast/package.nix b/pkgs/by-name/li/linecast/package.nix
new file mode 100644
index 000000000000..271a56056efe
--- /dev/null
+++ b/pkgs/by-name/li/linecast/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "linecast";
+  version = "2.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ashuttl";
+    repo = "linecast";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9y84PWXiwRh+yXN5rkM3K4269+qNer94oQ1SPpBbI4c=";
+  };
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    truststore
+    tzdata
+  ];
+
+  pythonImportsCheck = [
+    "linecast"
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "linecast";
+    description = "Weather, tides, the sun, the moon, and maps, in your terminal. The Old Farmer's Almanac meets Minitel";
+    longDescription = ''
+      linecast turns free public data into six live, mouse-friendly terminal apps.
+      It is pure Python, has no dependencies on macOS or Linux (and just two on Windows),
+      tries to match your terminal theme (on macOS and Linux), and needs no account or API key.
+    '';
+    homepage = "https://github.com/ashuttl/linecast";
+    downloadPage = "https://github.com/ashuttl/linecast/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/ashuttl/linecast/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    identifiers = {
+      cpeParts = {
+        vendor = "ashuttl";
+        product = "linecast";
+        version = finalAttrs.version;
+      };
+      purlParts = {
+        type = "github";
+        namespace = "ashuttl";
+        name = "linecast";
+        version = finalAttrs.version;
+      };
+    };
+    maintainers = with lib.maintainers; [ KristijanZic ];
+  };
+})
