From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntlm_theft: init at 0-unstable-2026-09-09
Date: Thu, 02 Apr 2026 21:27:39 +0000
Message-ID: <506133.patch.08cfe5caa476@nixpkgs.nixlore.dev>
In-Reply-To: <506133@nixpkgs.nixlore.dev>
References: <506133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506133/commits/08cfe5caa476f67a6eda95b51fb8697604a7ad87
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntlm_theft/package.nix | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/nt/ntlm_theft/package.nix

diff --git a/pkgs/by-name/nt/ntlm_theft/package.nix b/pkgs/by-name/nt/ntlm_theft/package.nix
new file mode 100644
index 000000000000..1cb1b3c42ee1
--- /dev/null
+++ b/pkgs/by-name/nt/ntlm_theft/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "ntlm_theft";
+  version = "0-unstable-2026-09-09";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Greenwolf";
+    repo = "ntlm_theft";
+    rev = "7ef7fb5cda5cc3b03d512f2a9bc4d17bb93d0656";
+    hash = "sha256-va1qDfQ0s1/VsZc9xCIqGBfI3EGl+sfYTvYDnJqFe+0=";
+  };
+
+  __structuredAttrs = true;
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    xlsxwriter
+  ];
+
+  postPatch = ''
+    # Fix file permissions as copytree normally inherits the ro permissions from the nix store which leads to unwriteable files
+    sed -i '/import shutil/a shutil.copystat = lambda *args, **kwargs: None' ntlm_theft.py
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  preVersionCheck = "export version=0.1.0";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Tool for generating multiple types of NTLMv2 hash theft files";
+    homepage = "https://github.com/Greenwolf/ntlm_theft";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ letgamer ];
+    mainProgram = "ntlm_theft";
+    platforms = lib.platforms.all;
+  };
+}
