From: "Kynson Szetau" <46522440+Kynson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] npq: init at 3.19.6
Date: Sat, 14 Nov 2026 06:41:47 +0000
Message-ID: <587985.patch.a163c8ad2ac8@nixpkgs.nixlore.dev>
In-Reply-To: <587985@nixpkgs.nixlore.dev>
References: <587985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587985/commits/a163c8ad2ac816839092e923b659fd37fb5b051a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9855777f868300b706ee1cf7b9e142fb395bf0d8)
---
 pkgs/by-name/np/npq/package.nix | 62 +++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/np/npq/package.nix

diff --git a/pkgs/by-name/np/npq/package.nix b/pkgs/by-name/np/npq/package.nix
new file mode 100644
index 000000000000..4b61bbdba078
--- /dev/null
+++ b/pkgs/by-name/np/npq/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchurl,
+  buildNpmPackage,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "npq";
+  version = "3.19.6";
+
+  src = fetchFromGitHub {
+    owner = "lirantal";
+    repo = "npq";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UCxo43RAJNH/60gDX99BPSCchvTb2wAJNcMXbQkROII=";
+  };
+
+  topPackagesFile = fetchurl {
+    # Note: There is only one tag called `latest`. Therefore, it cannot be pinned to a specific version.
+    url = "https://github.com/lirantal/npm-rank/releases/download/latest/list-package-names.json";
+    hash = "sha256-5EXd3kyhCUFXG/7pUxcs6FS7sRAZfRX0nNbzblCtkGI=";
+  };
+
+  # Skip the original npm build script
+  dontNpmBuild = true;
+
+  # npq uses semantic-release in CI so we need to patch the version in package.json and package-lock.json
+  postPatch = ''
+    echo "Patching package.json version to ${finalAttrs.version}..."
+    substituteInPlace package*.json \
+      --replace-fail '"version": "0.0.0-development"' '"version": "${finalAttrs.version}"'
+  '';
+
+  # This substitutes the original npm build script
+  preInstall = ''
+    echo "Copying list-package-names.json to data directory..."
+    cp ${finalAttrs.topPackagesFile} ./data/list-package-names.json
+  '';
+
+  stdenv = stdenvNoCC;
+
+  npmDepsHash = "sha256-vSj1aGxFL9l14eiJN1j8RvkMOpb+6KflhAX0BZ1znuw=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Marshall your npm/npm package installs";
+    homepage = "https://github.com/lirantal/npq";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kynsonszetau ];
+    changelog = "https://github.com/lirantal/npq/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = "npq";
+  };
+})
