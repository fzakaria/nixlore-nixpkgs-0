From: "erop" <177581171+Kalkaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vapor: init at 0.1.0
Date: Tue, 30 Jun 2026 04:04:10 +0000
Message-ID: <536886.patch.6852a8e50e03@nixpkgs.nixlore.dev>
In-Reply-To: <536886@nixpkgs.nixlore.dev>
References: <536886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536886/commits/6852a8e50e03ce1fcbf6a22d3b364ffec47ab6fc
X-GitHub-Login: Kalkaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  5 +++
 pkgs/by-name/va/vapor/package.nix | 60 +++++++++++++++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/va/vapor/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 409fddccce10..add838f12a54 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14980,6 +14980,11 @@
     github = "Kalitsune";
     githubId = 74075397;
   };
+  kalkaro = {
+    name = "Kalkaro";
+    github = "Kalkaro";
+    githubId = 177581171;
+  };
   kallisti-dev = {
     email = "kallisti.dev@gmail.com";
     github = "kallisti-dev";
diff --git a/pkgs/by-name/va/vapor/package.nix b/pkgs/by-name/va/vapor/package.nix
new file mode 100644
index 000000000000..76b9f3e30134
--- /dev/null
+++ b/pkgs/by-name/va/vapor/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  fetchFromGitHub,
+  gobject-introspection,
+  gtk4,
+  libadwaita,
+  python3Packages,
+  wrapGAppsHook4,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "vapor";
+  version = "0.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Kalkaro";
+    repo = "vapor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r+FiD7QND8gZLMDnE+dggBx2g9jcuDG/heZGbC4MAJU";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+  ];
+
+  dependencies = [
+    python3Packages.pygobject3
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  pythonImportsCheck = [
+    "vapor_shortcuts"
+  ];
+
+  meta = {
+    description = "Create Linux desktop launchers for Steam games with a GTK UI";
+    homepage = "https://github.com/Kalkaro/vapor";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kalkaro ];
+    mainProgram = "vapor";
+    platforms = lib.platforms.linux;
+  };
+})
