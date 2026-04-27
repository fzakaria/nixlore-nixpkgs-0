From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leshade: init at 2.5.0
Date: Mon, 27 Apr 2026 15:20:00 +0000
Message-ID: <514067.patch.c1babfe93b28@nixpkgs.nixlore.dev>
In-Reply-To: <514067@nixpkgs.nixlore.dev>
References: <514067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514067/commits/c1babfe93b287d2e6f99cd3d99e99b3a69605709
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leshade/package.nix | 72 +++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/le/leshade/package.nix

diff --git a/pkgs/by-name/le/leshade/package.nix b/pkgs/by-name/le/leshade/package.nix
new file mode 100644
index 000000000000..4010b0fc3639
--- /dev/null
+++ b/pkgs/by-name/le/leshade/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  qt6,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "leshade";
+  version = "2.5.0";
+
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "Ishidawg";
+    repo = "LeShade";
+    tag = finalAttrs.version;
+    hash = "sha256-QhfXs003/70zMWzYp1pZXICYHlt0GQnwCx4QgDDlsik=";
+  };
+
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtwayland
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pyside6
+    certifi
+  ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PYTHONPATH"
+    ":"
+    (placeholder "out" + "/share/leshade")
+  ];
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  postInstall = ''
+    rm $out/bin/leshade
+    cp $out/share/leshade/main.py $out/bin/leshade
+    chmod +x $out/bin/leshade
+
+    substituteInPlace $out/share/applications/leshade.desktop \
+      --replace-fail "Icon=io.github.ishidawg.LeShade" "Icon=leshade"
+  '';
+
+  meta = {
+    description = "ReShade manager for Linux";
+    mainProgram = "leshade";
+    homepage = "https://github.com/Ishidawg/LeShade";
+    changelog = "https://github.com/Ishidawg/LeShade/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ amadejkastelic ];
+    platforms = lib.platforms.linux;
+  };
+})
