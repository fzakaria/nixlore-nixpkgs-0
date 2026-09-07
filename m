From: "sorooris" <10185314+sorooris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] civicrm: split core from standalone
Date: Mon, 07 Sep 2026 19:35:45 +0000
Message-ID: <560997.patch.b8d4dddf2832@nixpkgs.nixlore.dev>
In-Reply-To: <560997@nixpkgs.nixlore.dev>
References: <560997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560997/commits/b8d4dddf2832b44728bd550421f54cbae65c5b78
X-GitHub-Login: sorooris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/civicrm-core/package.nix      | 38 ++++++++++++++++++
 .../by-name/ci/civicrm-standalone/package.nix | 39 +++++++++++++++++++
 pkgs/by-name/ci/civicrm/package.nix           | 38 ------------------
 3 files changed, 77 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/ci/civicrm-core/package.nix
 create mode 100644 pkgs/by-name/ci/civicrm-standalone/package.nix
 delete mode 100644 pkgs/by-name/ci/civicrm/package.nix

diff --git a/pkgs/by-name/ci/civicrm-core/package.nix b/pkgs/by-name/ci/civicrm-core/package.nix
new file mode 100644
index 000000000000..2607ae843b5a
--- /dev/null
+++ b/pkgs/by-name/ci/civicrm-core/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  php,
+  fetchFromGitHub,
+}:
+php.buildComposerProject2 (finalAttrs: {
+  pname = "civicrm-core";
+  version = "6.18.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+  dontUnpack = false;
+
+  src = fetchFromGitHub {
+    owner = "civicrm";
+    repo = "civicrm-core";
+    tag = finalAttrs.version;
+    hash = "sha256-qVTkwiP3FAl9b1AqHMbTG9Fp8UPaatjIvJQkROHY2t4=";
+  };
+
+  vendorHash = "sha256-Yp+pWbsFytydBZtxR1HIJVohWq3O//3SbVyysrQKIxc=";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/
+    cp -R . $out/
+    cp $out/bin/setup.conf.txt $out/bin/setup.conf
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://civicrm.org/";
+    changelog = "https://download.civicrm.org/release/${finalAttrs.version}";
+    description = "Core version of CiviCRM, a CRM software for non-profit organizations";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.sorooris ];
+    mainProgram = "civicrm";
+  };
+})
diff --git a/pkgs/by-name/ci/civicrm-standalone/package.nix b/pkgs/by-name/ci/civicrm-standalone/package.nix
new file mode 100644
index 000000000000..bbef11f07547
--- /dev/null
+++ b/pkgs/by-name/ci/civicrm-standalone/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  php,
+  fetchFromGitHub,
+  civicrm-core,
+}:
+php.buildComposerProject2 (finalAttrs: {
+  pname = "civicrm-standalone";
+  version = "1.0.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+  dontUnpack = false;
+
+  src = fetchFromGitHub {
+    owner = "civicrm";
+    repo = "civicrm-standalone";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-P49JDw6MGwhyIsgz8EmgKFuarPS3P4VRV5JnUudiYIg=";
+  };
+
+  vendorHash = "sha256-ninW1PL4d/S6m/04cB68Taj7sru73D8X02KISHZvScw=";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/core $out/private $out/public
+    cp -R $src/. $out/
+    cp -R ${civicrm-core}/. $out/core/
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://civicrm.org/";
+    changelog = "https://download.civicrm.org/release/${finalAttrs.version}";
+    description = "Standalone version of CiviCRM, a CRM software for non-profit organizations";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.sorooris ];
+    mainProgram = "civicrm-standalone";
+  };
+})
diff --git a/pkgs/by-name/ci/civicrm/package.nix b/pkgs/by-name/ci/civicrm/package.nix
deleted file mode 100644
index 0eba8c79ada7..000000000000
--- a/pkgs/by-name/ci/civicrm/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  php,
-  fetchFromGitHub,
-}:
-php.buildComposerProject2 (finalAttrs: {
-  pname = "civicrm-core";
-  version = "6.18.0";
-  __structuredAttrs = true;
-  strictDeps = true;
-  dontUnpack = false;
-
-  src = fetchFromGitHub {
-    owner = "civicrm";
-    repo = "civicrm-core";
-    tag = finalAttrs.version;
-    hash = "sha256-qVTkwiP3FAl9b1AqHMbTG9Fp8UPaatjIvJQkROHY2t4=";
-  };
-
-  vendorHash = "sha256-Yp+pWbsFytydBZtxR1HIJVohWq3O//3SbVyysrQKIxc=";
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/
-    cp -R . $out/
-    cp $out/bin/setup.conf.txt $out/bin/setup.conf
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://civicrm.org/";
-    changelog = "https://download.civicrm.org/release/${finalAttrs.version}";
-    description = "Standalone version of CiviCRM, a CRM software for non-profit organizations";
-    license = lib.licenses.agpl3Plus;
-    maintainers = [ lib.maintainers.sorooris ];
-    mainProgram = "civicrm";
-  };
-})
