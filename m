From: "Jean-Pierre de la Croix" <Jean-Pierre.de.la.Croix@jpl.nasa.gov>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flow5: init at 7.55
Date: Fri, 27 Mar 2026 16:47:46 +0000
Message-ID: <504152.patch.3b929e2577c7@nixpkgs.nixlore.dev>
In-Reply-To: <504152@nixpkgs.nixlore.dev>
References: <504152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504152/commits/3b929e2577c77881c2a95f5bbec835673d09eecc
X-GitHub-Login: jdelacroix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flow5/package.nix | 74 +++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/fl/flow5/package.nix

diff --git a/pkgs/by-name/fl/flow5/package.nix b/pkgs/by-name/fl/flow5/package.nix
new file mode 100644
index 000000000000..a5499b6ba45e
--- /dev/null
+++ b/pkgs/by-name/fl/flow5/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt6,
+  opencascade-occt,
+  openblasCompat,
+  gmsh,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "flow5";
+  version = "7.55";
+
+  src = fetchFromGitHub {
+    owner = "techwinder";
+    repo = "flow5";
+    tag = "v${finalAttrs.version}";
+    sha256 = "5NtYRIthJleYMHy0ZZt0TmCm0tNUqmMnmDd6PzIp6Ns=";
+  };
+
+  env.LC_ALL = "C.UTF-8";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    qt6.qmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    opencascade-occt
+    openblasCompat
+    openblasCompat.dev
+    gmsh
+  ];
+
+  preConfigure = ''
+    mkdir include
+    ln -s ${openblasCompat.dev}/include include/openblas
+
+    for f in fl5-lib/fl5-lib.pro fl5-app/fl5-app.pro; do
+
+      sed -i -E "/LIBS \+= -lopenblas$/a\\$(printf '\t')INCLUDEPATH += $PWD/include" $f
+
+      substituteInPlace "$f" \
+        --replace-fail "/usr/local/include/opencascade" "${opencascade-occt}/include/opencascade" \
+        --replace-fail "/usr/local/lib" "${opencascade-occt}/lib" \
+        --replace-fail "LIBS += -lopenblaso" "LIBS += -L${openblasCompat}/lib -lopenblaso" \
+        --replace-fail "LIBS += -lopenblasp" "LIBS += -L${openblasCompat}/lib -lopenblasp" \
+        --replace-fail "LIBS += -lopenblas" "LIBS += -L${openblasCompat}/lib -lopenblas"
+    done
+
+    for f in XFoil-lib/XFoil-lib.pro fl5-lib/fl5-lib.pro fl5-app/fl5-app.pro; do
+      substituteInPlace "$f" \
+        --replace-fail "PREFIX = /usr/local" "PREFIX = $out"
+    done
+
+    substituteInPlace fl5-app/fl5-app.pro \
+      --replace-fail 'desktop.path = $$(HOME)/.local/share/applications' "desktop.path = $out/share/applications"
+  '';
+
+  meta = {
+    description = "Potential flow solver with built-in pre- and post-processing functionalities";
+    homepage = "https://flow5.tech/flow5.html";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "flow5";
+    maintainers = with lib.maintainers; [ jdelacroix ];
+    platforms = lib.platforms.linux;
+  };
+})
