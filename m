From: "Aneesh Bhave" <aneesh1701@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] periodic-table-cli: init at 2.1.2
Date: Fri, 09 Jan 2026 17:38:15 +0000
Message-ID: <478478.patch.6b4ec64c1086@nixpkgs.nixlore.dev>
In-Reply-To: <478478@nixpkgs.nixlore.dev>
References: <478478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478478/commits/6b4ec64c108675272f6bc67ce1d8ab3cb49747d3
X-GitHub-Login: nouritsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- repo: https://github.com/spirometaxas/periodic-table-cli/
---
 .../pe/periodic-table-cli/package-lock.json   | 16 ++++++++
 .../by-name/pe/periodic-table-cli/package.nix | 40 +++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/pe/periodic-table-cli/package-lock.json
 create mode 100644 pkgs/by-name/pe/periodic-table-cli/package.nix

diff --git a/pkgs/by-name/pe/periodic-table-cli/package-lock.json b/pkgs/by-name/pe/periodic-table-cli/package-lock.json
new file mode 100644
index 000000000000..c4a87040a2a2
--- /dev/null
+++ b/pkgs/by-name/pe/periodic-table-cli/package-lock.json
@@ -0,0 +1,16 @@
+{
+  "name": "periodic-table-cli",
+  "version": "2.1.2",
+  "lockfileVersion": 3,
+  "requires": true,
+  "packages": {
+    "": {
+      "name": "periodic-table-cli",
+      "version": "2.1.2",
+      "license": "MIT",
+      "bin": {
+        "periodic-table-cli": "src/cli.js"
+      }
+    }
+  }
+}
diff --git a/pkgs/by-name/pe/periodic-table-cli/package.nix b/pkgs/by-name/pe/periodic-table-cli/package.nix
new file mode 100644
index 000000000000..5bdf69890ff0
--- /dev/null
+++ b/pkgs/by-name/pe/periodic-table-cli/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  nix-update-script,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "periodic-table-cli";
+  version = "2.1.2";
+
+  src = fetchFromGitHub {
+    owner = "spirometaxas";
+    repo = "periodic-table-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0b6JQWIH9BpfpeMDlsnxwsg1ai4xyCosmIphtYdTR5E=";
+  };
+
+  npmDepsHash = "sha256-36TjC+80gaU15UvkY9Ssc8sBoThsyclN1z8ux5b53Cc=";
+  dontNpmBuild = true;
+  forceEmptyCache = true;
+
+  postPatch = ''
+    cp ${./package-lock.json} package-lock.json
+  '';
+
+  preInstall = ''
+    mkdir node_modules/
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Interactive Periodic Table of Elements app for the console";
+    homepage = "https://github.com/spirometaxas/periodic-table-cli";
+    changelog = "https://github.com/spirometaxas/periodic-table-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nouritsu ];
+    mainProgram = "periodic-table-cli";
+  };
+})
