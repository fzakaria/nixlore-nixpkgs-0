From: "Guy-Marc APRIN" <2026@gm.casa>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lsdisplay: init at 0.2.5
Date: Sat, 22 Aug 2026 11:48:15 +0000
Message-ID: <555371.patch.5ffdc3add563@nixpkgs.nixlore.dev>
In-Reply-To: <555371@nixpkgs.nixlore.dev>
References: <555371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555371/commits/5ffdc3add56303edcf621759b85d922a678bfda9
X-GitHub-Login: AGuyMarc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsdisplay/package.nix | 51 +++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ls/lsdisplay/package.nix

diff --git a/pkgs/by-name/ls/lsdisplay/package.nix b/pkgs/by-name/ls/lsdisplay/package.nix
new file mode 100644
index 000000000000..5abd80561b47
--- /dev/null
+++ b/pkgs/by-name/ls/lsdisplay/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "lsdisplay";
+  version = "0.2.5";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "AGuyMarc";
+    repo = "lsdisplay";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-69c33rZeLAuIDiFfoKLurSbfIOb6P7RLMVnp4DPgRCs=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage lsdisplay.1
+  '';
+
+  # Single-file pure-Python 3 program, no runtime dependencies.
+  pythonImportsCheck = [ "lsdisplay" ];
+
+  # The unittest suite only invokes the script itself (--help/--version) and
+  # mocks everything else, so it runs without an X server.
+  nativeCheckInputs = [ python3Packages.unittestCheckHook ];
+  unittestFlagsArray = [
+    "-s"
+    "tests"
+    "-v"
+  ];
+
+  meta = {
+    description = "List connected displays — like lsusb/lspci but for screens";
+    homepage = "https://github.com/AGuyMarc/lsdisplay";
+    changelog = "https://github.com/AGuyMarc/lsdisplay/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "lsdisplay";
+    maintainers = with lib.maintainers; [ guy-marc-aprin ];
+    platforms = lib.platforms.linux;
+  };
+})
