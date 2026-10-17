From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.paperless-ngx-erechnung: init at 0.1.3
Date: Sat, 17 Oct 2026 01:48:22 +0000
Message-ID: <575078.patch.9f710c458c4b@nixpkgs.nixlore.dev>
In-Reply-To: <575078@nixpkgs.nixlore.dev>
References: <575078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575078/commits/9f710c458c4b16d15c7c80846b4d5ab74f50aaaa
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../paperless-ngx-erechnung/default.nix       | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/paperless-ngx-erechnung/default.nix

diff --git a/pkgs/development/python-modules/paperless-ngx-erechnung/default.nix b/pkgs/development/python-modules/paperless-ngx-erechnung/default.nix
new file mode 100644
index 000000000000..b65bdef456bd
--- /dev/null
+++ b/pkgs/development/python-modules/paperless-ngx-erechnung/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  lxml,
+  pikepdf,
+  pypdfium2,
+  saxonche,
+  pillow,
+  fop,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "paperless-ngx-erechnung";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bitbetterde";
+    repo = "paperless-ngx-erechnung";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cdi3dFloqN1XvMaojdrU39Z9kskEabxMgK5KklBazsU=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/paperless_ngx_erechnung/rendering.py \
+      --replace-fail 'shutil.which("fop")' '"${lib.getExe fop}"'
+  '';
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    lxml
+    pikepdf
+    pypdfium2
+    saxonche
+    pillow
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "paperless_ngx_erechnung" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "XRechnung and ZUGFeRD/Factur-X parser plugin for Paperless-ngx";
+    homepage = "https://github.com/bitbetterde/paperless-ngx-erechnung";
+    changelog = "https://github.com/bitbetterde/paperless-ngx-erechnung/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00259849c3e7..0308f007a2eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13222,6 +13222,10 @@ self: super: with self; {
 
   paperbush = callPackage ../development/python-modules/paperbush { };
 
+  paperless-ngx-erechnung = callPackage ../development/python-modules/paperless-ngx-erechnung {
+    inherit (pkgs) fop;
+  };
+
   papermill = callPackage ../development/python-modules/papermill { };
 
   paperwork-backend = callPackage ../applications/office/paperwork/paperwork-backend.nix { };
