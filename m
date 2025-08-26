From: "Tygo van den Hurk" <91738110+Tygo-van-den-Hurk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbcat: init at 1.0.0
Date: Tue, 26 Aug 2025 12:08:03 +0000
Message-ID: <437099.patch.07bb2186dfe5@nixpkgs.nixlore.dev>
In-Reply-To: <437099@nixpkgs.nixlore.dev>
References: <437099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437099/commits/07bb2186dfe5e9b3f459ff1b0f2fa22cd7f0fec5
X-GitHub-Login: Tygo-van-den-Hurk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbcat/package.nix | 45 +++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/nb/nbcat/package.nix

diff --git a/pkgs/by-name/nb/nbcat/package.nix b/pkgs/by-name/nb/nbcat/package.nix
new file mode 100644
index 000000000000..3d0781e18838
--- /dev/null
+++ b/pkgs/by-name/nb/nbcat/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3Packages,
+  versionCheckHook,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "nbcat";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "akopdev";
+    repo = "nbcat";
+    tag = "v${version}";
+    hash = "sha256-DD5/KPKdz1VgPWZqjal98UrbACoVvEls/LnMY1AYRdw=";
+  };
+
+  pyproject = true;
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    argcomplete
+    markdownify
+    pydantic
+    requests
+    rich
+    textual
+    textual-image
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Preview Jupyter notebooks directly in your terminal. Like cat but for `.ipynb` files!";
+    homepage = "https://github.com/akopdev/nbcat";
+    mainProgram = "nbcat";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      Tygo-van-den-Hurk
+    ];
+  };
+}
