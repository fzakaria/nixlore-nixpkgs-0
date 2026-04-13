From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aqtinstall: init at 3.3.0
Date: Mon, 13 Apr 2026 12:50:32 +0000
Message-ID: <509559.patch.bdf4310603ff@nixpkgs.nixlore.dev>
In-Reply-To: <509559@nixpkgs.nixlore.dev>
References: <509559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509559/commits/bdf4310603fffc6668144e36723cc381af723e20
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aq/aqtinstall/package.nix | 55 ++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/aq/aqtinstall/package.nix

diff --git a/pkgs/by-name/aq/aqtinstall/package.nix b/pkgs/by-name/aq/aqtinstall/package.nix
new file mode 100644
index 000000000000..978f4c5e48df
--- /dev/null
+++ b/pkgs/by-name/aq/aqtinstall/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "aqtinstall";
+  version = "3.3.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "miurahr";
+    repo = "aqtinstall";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CXG8GH1MSS2HhDA/SnqQP7mQG+/OfZ5P6JRG8ZIVlLs=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"bs4"' '"beautifulsoup4"'
+  '';
+
+  dependencies = with python3Packages; [
+    beautifulsoup4
+    defusedxml
+    humanize
+    patch-ng
+    py7zr
+    requests
+    semantic-version
+    texttable
+  ];
+
+  # Tests require network access
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Unofficial Qt installer";
+    homepage = "https://github.com/miurahr/aqtinstall";
+    changelog = "https://github.com/miurahr/aqtinstall/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ BatteredBunny ];
+    mainProgram = "aqt";
+  };
+})
