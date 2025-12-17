From: "Gon Solo" <gonsolo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Wed, 17 Dec 2025 16:16:56 +0000
Message-ID: <471712.patch.8e17357b0a86@nixpkgs.nixlore.dev>
In-Reply-To: <471712@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712/commits/8e17357b0a860c7b6c47b7d1c0b03659a4218593
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mohamed Gaber <me@donn.website>
Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 pkgs/by-name/li/librelane/package.nix | 96 +++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/li/librelane/package.nix

diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
new file mode 100644
index 000000000000..e0dc5de554e7
--- /dev/null
+++ b/pkgs/by-name/li/librelane/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  makeWrapper,
+
+  # dependencies
+  pdk-ciel,
+
+  # wrapper runtime dependencies
+  abc-verifier,
+  klayout,
+  magic-vlsi,
+  netgen-vlsi,
+  openroad,
+  ruby,
+  verilator,
+  yosys,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "librelane";
+  version = "3.0.0.dev47-unstable-2026-01-12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "librelane";
+    repo = "librelane";
+    rev = "f1efecac3151f3275fa2ea7d656f8ea7e3225a9d";
+    hash = "sha256-XZHypZ+Ht1Zbb0N9VBUmrZKwWuqYA0/w7DpZBOO9KU8=";
+  };
+
+  build-system = [
+    python3Packages.poetry-core
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  pythonRelaxDeps = [
+    "click"
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    cloup
+    deprecated
+    httpx
+    libparse-python
+    lxml
+    numpy
+    pandas
+    pdk-ciel
+    psutil
+    python3Packages.klayout
+    pyyaml
+    rapidfuzz
+    rich
+    semver
+    tkinter
+    yamlcore
+  ];
+
+  postInstall = ''
+    cp -r librelane/scripts $out/${python3Packages.python.sitePackages}/librelane/
+    cp -r librelane/examples $out/${python3Packages.python.sitePackages}/librelane/
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/librelane \
+      --suffix PYTHONPATH : "$PYTHONPATH" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          abc-verifier
+          klayout
+          magic-vlsi
+          netgen-vlsi
+          openroad
+          ruby
+          verilator
+          yosys
+        ]
+      }
+  '';
+
+  meta = {
+    description = "ASIC implementation flow infrastructure";
+    homepage = "https://github.com/librelane/librelane";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.gonsolo ];
+    mainProgram = "librelane";
+  };
+})
