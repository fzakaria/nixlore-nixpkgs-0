From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] WIP: kidiff: init at 2.5.9
Date: Tue, 19 May 2026 05:48:22 +0000
Message-ID: <521824.patch.8abc3463bec1@nixpkgs.nixlore.dev>
In-Reply-To: <521824@nixpkgs.nixlore.dev>
References: <521824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521824/commits/8abc3463bec141cba6cc4268f1ca10348f6cdf57
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kidiff/package.nix | 65 ++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ki/kidiff/package.nix

diff --git a/pkgs/by-name/ki/kidiff/package.nix b/pkgs/by-name/ki/kidiff/package.nix
new file mode 100644
index 000000000000..52f3b05a67b5
--- /dev/null
+++ b/pkgs/by-name/ki/kidiff/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  imagemagick,
+
+  makeFontsConf,
+  roboto,
+  ghostscript,
+  librsvg,
+}:
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "kidiff";
+  version = "2.5.9";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "INTI-CMNB";
+    repo = "KiDiff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tIK8VwTk07NpIsEAC/XdKq2jSto7lacbNZUuqw9lkaM=";
+  };
+
+  postPatch = ''
+    substituteInPlace tests/utils/context.py \
+      --replace-fail "COVERAGE_SCRIPT = 'python3-coverage'" "COVERAGE_SCRIPT = 'coverage3'" \
+      --replace-fail "ae = int(res.stderr.decode())" "ae = int(res.stderr.decode().strip().split(' ')[0])"
+  '';
+
+  build-system = [ python3.pkgs.setuptools ];
+  dependencies = with python3.pkgs; [
+    kiauto
+    kicad
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+    coverage
+    imagemagick
+    ghostscript
+    kiauto
+    kicad
+    librsvg
+  ];
+  pytestFlags = [ "--test_dir=kidiff_tests" ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+    export FONTCONFIG_FILE=${
+      makeFontsConf {
+        fontDirectories = [ roboto ];
+      }
+    }
+  '';
+
+  meta = {
+    description = "PDF file generator showing the diff between two KiCad PCB/SCH files";
+    homepage = "https://github.com/INTI-CMNB/KiDiff";
+    changelog = "https://github.com/INTI-CMNB/KiDiff/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.ryand56 ];
+  };
+})
