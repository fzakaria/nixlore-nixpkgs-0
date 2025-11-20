From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cutadapt: init at 5.2
Date: Thu, 20 Nov 2025 21:06:23 +0000
Message-ID: <463556.patch.2e34091d91ad@nixpkgs.nixlore.dev>
In-Reply-To: <463556@nixpkgs.nixlore.dev>
References: <463556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463556/commits/2e34091d91ad6dcec2b2d0b0f1fc54337cbb8891
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestions from code review

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/cu/cutadapt/package.nix | 66 ++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/cu/cutadapt/package.nix

diff --git a/pkgs/by-name/cu/cutadapt/package.nix b/pkgs/by-name/cu/cutadapt/package.nix
new file mode 100644
index 000000000000..15648dc20eaf
--- /dev/null
+++ b/pkgs/by-name/cu/cutadapt/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+
+  # update
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "cutadapt";
+  version = "5.2";
+  pyproject = true;
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+    cython
+  ];
+
+  src = fetchFromGitHub {
+    owner = "marcelm";
+    repo = "cutadapt";
+    tag = "v${version}";
+    hash = "sha256-CA6wp0By+TivsghR0tWHPvqXdSSvcMCzFOOnrUydKUI=";
+  };
+
+  dependencies = with python3Packages; [
+    xopen
+    dnaio
+  ];
+
+  pythonImportsCheck = [ "cutadapt" ];
+
+  preCheck = ''
+    # some tests use the executable
+    export PATH="$out/bin:$PATH"
+  '';
+
+  disabledTests = [
+    # the `env` argument of `check_call` deletes PYTHONPATH, so it doesn't
+    # find the cutadapt module. Probably nix sandbox specific
+    "test_non_utf8_locale"
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-mock
+    pytest-timeout
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Removes adapters from nucleic acid sequencing reads";
+    longDescription = ''
+      This bioinformatics tool finds and removes adapter sequences, primers,
+      poly-A tails and other types of unwanted sequences from your
+      high-throughput sequencing reads in an error-tolerant way.
+    '';
+    homepage = "https://cutadapt.readthedocs.io";
+    downloadPage = "https://github.com/marcelm/cutadapt/tags";
+    changelog = "https://cutadapt.readthedocs.io/en/stable/changes.html";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kupac ];
+  };
+}
