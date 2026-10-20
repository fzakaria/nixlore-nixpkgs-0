From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arver: init at 1.5.0
Date: Tue, 20 Oct 2026 22:16:46 +0000
Message-ID: <576570.patch.b623ed7bb01f@nixpkgs.nixlore.dev>
In-Reply-To: <576570@nixpkgs.nixlore.dev>
References: <576570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576570/commits/b623ed7bb01f4a2775e43e97a5a49c46358d4e56
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arver/package.nix | 65 +++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ar/arver/package.nix

diff --git a/pkgs/by-name/ar/arver/package.nix b/pkgs/by-name/ar/arver/package.nix
new file mode 100644
index 000000000000..bdc1b23f7e52
--- /dev/null
+++ b/pkgs/by-name/ar/arver/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gobject-introspection,
+  libsndfile,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "arver";
+  version = "1.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "arcctgx";
+    repo = "ARver";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-bIvjZ2fR/JeEXMVYOgAP2XkwFXn/zzS3hFz/5cgkuJg=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+  ];
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    discid
+    musicbrainzngs
+    pycdio
+    requests
+  ];
+
+  buildInputs = [ libsndfile ];
+
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  doInstallCheck = true;
+
+  nativeCheckInputs = [ python3Packages.unittestCheckHook ];
+  unittestFlags = [
+    "-s"
+    "tests"
+    "-v"
+    "-p"
+    "*_test.py"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/arcctgx/ARver";
+    description = "Application for verifying CD rips using AccurateRip database";
+    maintainers = with lib.maintainers; [ Cameo007 ];
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "arver";
+  };
+})
