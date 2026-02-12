From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yargen: rename from yarGen
Date: Thu, 12 Feb 2026 09:29:20 +0000
Message-ID: <489738.patch.1d96888d17ca@nixpkgs.nixlore.dev>
In-Reply-To: <489738@nixpkgs.nixlore.dev>
References: <489738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489738/commits/1d96888d17caa918cf2f05406238d3e2b2ddd173
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/ya/yarGen/package.nix | 60 ----------------------------
 pkgs/by-name/ya/yargen/package.nix | 63 ++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix         |  1 +
 3 files changed, 64 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/by-name/ya/yarGen/package.nix
 create mode 100644 pkgs/by-name/ya/yargen/package.nix

diff --git a/pkgs/by-name/ya/yarGen/package.nix b/pkgs/by-name/ya/yarGen/package.nix
deleted file mode 100644
index 2d241a9e88ff..000000000000
--- a/pkgs/by-name/ya/yarGen/package.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-  fetchpatch,
-}:
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "yarGen";
-  version = "0.23.4";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "Neo23x0";
-    repo = "yarGen";
-    rev = finalAttrs.version;
-    sha256 = "6PJNAeeLAyUlZcIi0g57sO1Ex6atn7JhbK9kDbNrZ6A=";
-  };
-
-  patches = [
-    # https://github.com/Neo23x0/yarGen/pull/33
-    (fetchpatch {
-      name = "use-built-in-scandir.patch";
-      url = "https://github.com/Neo23x0/yarGen/commit/cae14ac8efeb5536885792cae99d1d0f7fb6fde3.patch";
-      sha256 = "0z6925r7n1iysld5c8li5nkm1dbxg8j7pn0626a4vic525vf8ndl";
-    })
-    # https://github.com/Neo23x0/yarGen/pull/34
-    (fetchpatch {
-      name = "use-cwd-for-abspath.patch";
-      url = "https://github.com/Neo23x0/yarGen/commit/441dafb702149f5728c2c6736fc08741a46deb26.patch";
-      sha256 = "lNp3oC2BM7tBzN4AetvPr+xJLz6KkZxQmsldeZaxJQU=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace yarGen.py \
-      --replace "./3rdparty/strings.xml" "$out/share/yarGen/3rdparty/strings.xml"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dt "$out/bin" yarGen.py
-    install -Dt "$out/share/yarGen/3rdparty" 3rdparty/strings.xml
-
-    runHook postInstall
-  '';
-
-  propagatedBuildInputs = with python3.pkgs; [
-    pefile
-    lxml
-  ];
-
-  meta = {
-    description = "Generator for YARA rules";
-    mainProgram = "yarGen.py";
-    homepage = "https://github.com/Neo23x0/yarGen";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/by-name/ya/yargen/package.nix b/pkgs/by-name/ya/yargen/package.nix
new file mode 100644
index 000000000000..5621428ab6d6
--- /dev/null
+++ b/pkgs/by-name/ya/yargen/package.nix
@@ -0,0 +1,63 @@
+# TODO: yargen has been deprecated in favor or [yargen-go](https://github.com/Neo23x0/yarGen-Go)
+#       package yargen-go and drop yargen
+
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  fetchpatch,
+}:
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "yargen";
+  version = "0.23.4";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "Neo23x0";
+    repo = "yarGen";
+    rev = finalAttrs.version;
+    sha256 = "6PJNAeeLAyUlZcIi0g57sO1Ex6atn7JhbK9kDbNrZ6A=";
+  };
+
+  patches = [
+    # https://github.com/Neo23x0/yarGen/pull/33
+    (fetchpatch {
+      name = "use-built-in-scandir.patch";
+      url = "https://github.com/Neo23x0/yarGen/commit/cae14ac8efeb5536885792cae99d1d0f7fb6fde3.patch";
+      sha256 = "0z6925r7n1iysld5c8li5nkm1dbxg8j7pn0626a4vic525vf8ndl";
+    })
+    # https://github.com/Neo23x0/yarGen/pull/34
+    (fetchpatch {
+      name = "use-cwd-for-abspath.patch";
+      url = "https://github.com/Neo23x0/yarGen/commit/441dafb702149f5728c2c6736fc08741a46deb26.patch";
+      sha256 = "lNp3oC2BM7tBzN4AetvPr+xJLz6KkZxQmsldeZaxJQU=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace yarGen.py \
+      --replace "./3rdparty/strings.xml" "$out/share/yarGen/3rdparty/strings.xml"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dt "$out/bin" yarGen.py
+    install -Dt "$out/share/yarGen/3rdparty" 3rdparty/strings.xml
+
+    runHook postInstall
+  '';
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pefile
+    lxml
+  ];
+
+  meta = {
+    description = "Generator for YARA rules";
+    mainProgram = "yarGen.py";
+    homepage = "https://github.com/Neo23x0/yarGen";
+    license = lib.licenses.bsd3;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e710cbae31af..e58148ef7330 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2351,6 +2351,7 @@ mapAliases {
   yafaray-core = throw "'yafaray-core' has been renamed to/replaced by 'libyafaray'"; # Converted to throw 2025-10-27
   yaml-cpp_0_3 = throw "yaml-cpp_0_3 has been removed, as it was unused"; # Added 2025-09-16
   yamlpath = throw "'yamlpath' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
+  yarGen = warnAlias "'yarGen' has been renamed to 'yargen'" yargen; # Added 2026-02-12
   yeahwm = throw "'yeahwm' has been removed, as it was broken and unmaintained upstream."; # Added 2025-06-12
   yosys-synlig = throw "yosys-synlig has been removed because it is unmaintained upstream and incompatible with current Yosys versions."; # Added 2026-01-06
   youtube-music = lib.warnOnInstantiate "'youtube-music' has been renamed to 'pear-desktop'" pear-desktop; # Added 2025-12-23
