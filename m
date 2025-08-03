From: "DrymarchonShaun" <DrymarchonShaun@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gamma-launcher: init at 2.5
Date: Sun, 03 Aug 2025 01:46:19 +0000
Message-ID: <430510.patch.f8acacb9ad37@nixpkgs.nixlore.dev>
In-Reply-To: <430510@nixpkgs.nixlore.dev>
References: <430510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430510/commits/f8acacb9ad3784d37fc1dd7dcc18e23e27e69ee0
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamma-launcher/package.nix | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ga/gamma-launcher/package.nix

diff --git a/pkgs/by-name/ga/gamma-launcher/package.nix b/pkgs/by-name/ga/gamma-launcher/package.nix
new file mode 100644
index 000000000000..c1559f169a43
--- /dev/null
+++ b/pkgs/by-name/ga/gamma-launcher/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "gamma-launcher";
+  version = "2.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Mord3rca";
+    repo = "gamma-launcher";
+    tag = "v${version}";
+    hash = "sha256-qzjfgDFimEL6vtsJBubY6fHsokilDB248WwHJt3F7fI=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    beautifulsoup4
+    cloudscraper
+    gitpython
+    platformdirs
+    py7zr
+    python-unrar
+    requests
+    tenacity
+    tqdm
+  ];
+
+  nativeCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Python cli to download S.T.A.L.K.E.R. GAMMA";
+    changelog = "https://github.com/Mord3rca/gamma-launcher/releases/tag/v${version}";
+    homepage = "https://github.com/Mord3rca/gamma-launcher";
+    mainProgram = "gamma-launcher";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ DrymarchonShaun ];
+    platforms = lib.platforms.linux;
+  };
+}
