From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbml-renderer: init at 1.0.31
Date: Fri, 11 Sep 2026 07:38:33 +0000
Message-ID: <562194.patch.ad10084624f5@nixpkgs.nixlore.dev>
In-Reply-To: <562194@nixpkgs.nixlore.dev>
References: <562194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562194/commits/ad10084624f584a34b08120e397338ab1f73fba5
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/softwaretechnik-berlin/dbml-renderer

Assisted-by: nix-init
---
 pkgs/by-name/db/dbml-renderer/package.nix | 37 +++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/db/dbml-renderer/package.nix

diff --git a/pkgs/by-name/db/dbml-renderer/package.nix b/pkgs/by-name/db/dbml-renderer/package.nix
new file mode 100644
index 000000000000..beb8d0571405
--- /dev/null
+++ b/pkgs/by-name/db/dbml-renderer/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "dbml-renderer";
+  version = "1.0.31";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "softwaretechnik-berlin";
+    repo = "dbml-renderer";
+    tag = finalAttrs.version;
+    hash = "sha256-2CRdC6IAmnF1s/NfngCJSIl+gtuXA4CfjsM+RBpOmc0=";
+  };
+
+  npmDepsHash = "sha256-Ha0HJTJNZ/+tfszpKkfjDathjxJn3+lTiIncZ97s6LA=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI to render DBML files to SVG images";
+    homepage = "https://github.com/softwaretechnik-berlin/dbml-renderer";
+    changelog = "https://github.com/softwaretechnik-berlin/dbml-renderer/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "dbml-renderer";
+    platforms = lib.platforms.all;
+  };
+})
