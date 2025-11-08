From: "Letgamer" <alexstephan005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evil-winrm-py: init at 1.5.0
Date: Sat, 08 Nov 2025 21:37:09 +0000
Message-ID: <459876.patch.fa819afd505d@nixpkgs.nixlore.dev>
In-Reply-To: <459876@nixpkgs.nixlore.dev>
References: <459876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459876/commits/fa819afd505d9d7dbadf79d62ac7ab9d751896ce
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evil-winrm-py/package.nix | 57 +++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ev/evil-winrm-py/package.nix

diff --git a/pkgs/by-name/ev/evil-winrm-py/package.nix b/pkgs/by-name/ev/evil-winrm-py/package.nix
new file mode 100644
index 000000000000..8b54b252b938
--- /dev/null
+++ b/pkgs/by-name/ev/evil-winrm-py/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  libkrb5,
+  versionCheckHook,
+  nix-update-script,
+  enableKerberos ? true,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "evil-winrm-py";
+  version = "1.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adityatelange";
+    repo = "evil-winrm-py";
+    tag = "v${version}";
+    hash = "sha256-IACFPPlkgyJh78p6Jy740CQqcySkMTV/8VVPSRJKTPI=";
+  };
+
+  # Removes the additional binary ewp
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail '"ewp = evil_winrm_py.evil_winrm_py:main",' ""
+  '';
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies =
+    with python3Packages;
+    [
+      pypsrp
+      prompt-toolkit
+      tqdm
+    ]
+    ++ lib.optionals enableKerberos pypsrp.optional-dependencies.kerberos;
+
+  # Add the C library if Kerberos is enabled
+  buildInputs = lib.optionals enableKerberos [ libkrb5 ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Execute commands interactively on remote Windows machines using the WinRM protocol";
+    homepage = "https://github.com/adityatelange/evil-winrm-py";
+    changelog = "https://github.com/adityatelange/evil-winrm-py/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ letgamer ];
+    mainProgram = "evil-winrm-py";
+  };
+}
