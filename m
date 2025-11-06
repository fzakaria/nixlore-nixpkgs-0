From: "Letgamer" <alexstephan005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wmiexec-pro: init at 0.4.1-unstable-2026-03-24
Date: Thu, 06 Nov 2025 10:22:30 +0000
Message-ID: <459107.patch.f0b201b2e360@nixpkgs.nixlore.dev>
In-Reply-To: <459107@nixpkgs.nixlore.dev>
References: <459107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459107/commits/f0b201b2e3609f943b10e7c04a2e24a29b1cf0ba
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wmiexec-pro/package.nix | 42 +++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/wm/wmiexec-pro/package.nix

diff --git a/pkgs/by-name/wm/wmiexec-pro/package.nix b/pkgs/by-name/wm/wmiexec-pro/package.nix
new file mode 100644
index 000000000000..ead1cde3b0dc
--- /dev/null
+++ b/pkgs/by-name/wm/wmiexec-pro/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "wmiexec-pro";
+  version = "0.4.1-unstable-2026-03-24";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "XiaoliChan";
+    repo = "wmiexec-Pro";
+    rev = "eeb3afc6bd9b7caadc7dc0adfcb53ef79ff555f4";
+    hash = "sha256-j4azC3iJp7GHi0GDS8fO6NnOcNvQutKlKyOnbhMyb5U=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    impacket
+    numpy
+    rich
+  ];
+
+  postInstall = ''
+    mv $out/bin/wmiexec-pro{.py,}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "New generation of wmiexec.py with AV evasion features";
+    homepage = "https://github.com/XiaoliChan/wmiexec-Pro";
+    changelog = "https://github.com/XiaoliChan/wmiexec-Pro/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ letgamer ];
+    mainProgram = "wmiexec-pro";
+  };
+})
