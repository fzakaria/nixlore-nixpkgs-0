From: "Martijn Daniels" <TheRealGLH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yet-another-monochrome-icon-set: init at 1.3.7
Date: Tue, 28 Apr 2026 19:55:42 +0000
Message-ID: <514530.patch.4e34486e8659@nixpkgs.nixlore.dev>
In-Reply-To: <514530@nixpkgs.nixlore.dev>
References: <514530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514530/commits/4e34486e8659fe5617a4fe39ec72980745fc5091
X-GitHub-Login: TheRealGLH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ye/yet-another-monochrome-icon-set/package.nix

diff --git a/pkgs/by-name/ye/yet-another-monochrome-icon-set/package.nix b/pkgs/by-name/ye/yet-another-monochrome-icon-set/package.nix
new file mode 100644
index 000000000000..a2a30c6c4330
--- /dev/null
+++ b/pkgs/by-name/ye/yet-another-monochrome-icon-set/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  plasma5Packages,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "yet-another-monochrome-icon-set";
+  version = "1.3.7";
+
+  src = fetchzip {
+    url = "https://bitbucket.org/dirn-typo/yet-another-monochrome-icon-set/get/82cc7fe71231d6dd48c8d497f76f41471fa47c20.zip";
+    hash = "sha256-OBlREiChDzTyyrA+CjPmjvzypzHYbZK6vMFrgrBQdzE=";
+    stripRoot = true;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    themeDir="$out/share/icons/yet-another-monochrome-icon-set"
+    mkdir -p "$themeDir"
+    cp -R ./* "$themeDir/"
+    test -f "$themeDir/index.theme"
+    runHook postInstall
+  '';
+
+  propagatedBuildInputs = [
+    plasma5Packages.breeze-icons
+  ];
+
+  meta = {
+    description = "Monochrome icon theme for KDE Plasma desktops";
+    homepage = "https://store.kde.org/p/2303161";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.therealglh ];
+  };
+}
