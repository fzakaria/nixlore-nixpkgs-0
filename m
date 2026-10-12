From: "Prophet" <206461177+UndefProphet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terrascope: init at 1.1.0
Date: Mon, 12 Oct 2026 23:55:41 +0000
Message-ID: <573419.patch.3db263829335@nixpkgs.nixlore.dev>
In-Reply-To: <573419@nixpkgs.nixlore.dev>
References: <573419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573419/commits/3db263829335da7668ee4ed8a8153744eeaa572c
X-GitHub-Login: UndefProphet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terrascope/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/te/terrascope/package.nix

diff --git a/pkgs/by-name/te/terrascope/package.nix b/pkgs/by-name/te/terrascope/package.nix
new file mode 100644
index 000000000000..f65f3b0072de
--- /dev/null
+++ b/pkgs/by-name/te/terrascope/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "terrascope";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "a-shygun";
+    repo = "Terrascope";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pWkOwzxQZon70JTitJukFpylpaCSPlZeF8zAgpHz9D4=";
+  };
+
+  pyproject = true;
+  build-system = [ python3Packages.hatchling ];
+  pythonImportsCheck = [ "terrascope" ];
+
+  dependencies = with python3Packages; [
+    numpy
+    pillow
+    pyyaml
+    pyshp
+    babel
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terrascope is an interactive world map for the terminal. It renders countries, place names, live aircraft, city weather, a radar overlay, earthquakes, and day/night bands with curses, Unicode Braille cells, and terminal colors.";
+    homepage = "https://github.com/a-shygun/Terrascope";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ undefprophet ];
+    mainProgram = "terrascope";
+    platforms = lib.platforms.unix;
+  };
+})
