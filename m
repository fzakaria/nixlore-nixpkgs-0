From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-numismat: init at 1.11.2
Date: Sun, 12 Apr 2026 17:34:50 +0000
Message-ID: <509322.patch.00169cac3417@nixpkgs.nixlore.dev>
In-Reply-To: <509322@nixpkgs.nixlore.dev>
References: <509322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509322/commits/00169cac3417d1f8b02487de54c2b5992c705ddb
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-numismat/package.nix | 62 +++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/op/open-numismat/package.nix

diff --git a/pkgs/by-name/op/open-numismat/package.nix b/pkgs/by-name/op/open-numismat/package.nix
new file mode 100644
index 000000000000..98d43ac8abcf
--- /dev/null
+++ b/pkgs/by-name/op/open-numismat/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "open-numismat";
+  version = "1.11.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenNumismat";
+    repo = "open-numismat";
+    tag = finalAttrs.version;
+    hash = "sha256-nt+vFtYMd6nR/ZOGUeXQCMOG/dv6tRYuo0/mcb4swdM=";
+    fetchSubmodules = true;
+  };
+
+  __structuredAttrs = true;
+
+  build-system = [
+    python3.pkgs.setuptools
+  ];
+
+  dependencies =
+    with python3.pkgs;
+    [
+      imagehash
+      jinja2
+      lxml
+      numpy
+      opencv-python-headless
+      openpyxl
+      pillow
+      pyside6
+      python-dateutil
+      rembg
+      scipy
+      urllib3
+      zxing-cpp
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isWindows [
+      pywin32
+    ];
+
+  pythonImportsCheck = [
+    "OpenNumismat"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "intended primarily for registering a collection of coins, but also suitable for other types of collectibles";
+    homepage = "https://opennumismat.github.io";
+    changelog = "https://opennumismat.github.io/open-numismat/history.html";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ malik ];
+    mainProgram = "open-numismat";
+  };
+})
