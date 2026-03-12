From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcompose: init at 0.5.1
Date: Thu, 12 Mar 2026 14:21:05 +0000
Message-ID: <499275.patch.1af1956174a7@nixpkgs.nixlore.dev>
In-Reply-To: <499275@nixpkgs.nixlore.dev>
References: <499275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499275/commits/1af1956174a7db5e9f8046cbeb92bc1e0d49175b
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcompose/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/xc/xcompose/package.nix

diff --git a/pkgs/by-name/xc/xcompose/package.nix b/pkgs/by-name/xc/xcompose/package.nix
new file mode 100644
index 000000000000..f80ee6d014ea
--- /dev/null
+++ b/pkgs/by-name/xc/xcompose/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  xorgproto,
+  libx11,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "xcompose";
+  version = "0.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Udzu";
+    repo = "xcompose";
+    rev = "v${version}";
+    hash = "sha256-TO7HqGoq9uq6USkvvDubBK3VC0i23yOqSo/t5B1xTiI=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/xcompose/__init__.py \
+      --replace-fail /usr/include/X11 ${xorgproto}/include/X11 \
+      --replace-fail /usr/share/X11 ${libx11}/share/X11
+  '';
+
+  build-system = [
+    python3.pkgs.hatchling
+  ];
+
+  dependencies = with python3.pkgs; [
+    pygtrie
+  ];
+
+  pythonImportsCheck = [
+    "xcompose"
+  ];
+
+  meta = {
+    description = "Utility for managing X11 compose key sequences";
+    homepage = "https://github.com/Udzu/xcompose";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ncfavier ];
+    mainProgram = "xcompose";
+  };
+}
