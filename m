From: "Nicolas Goudry" <ngoudry.ext@lfdj.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-rain: init at 0-unstable-2026-04-30
Date: Tue, 05 May 2026 23:23:29 +0000
Message-ID: <517059.patch.efe2b49cb3e8@nixpkgs.nixlore.dev>
In-Reply-To: <517059@nixpkgs.nixlore.dev>
References: <517059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517059/commits/efe2b49cb3e8dbe83e1b7d1cfb16d5afcf7ad2d1
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/terminal-rain-lightning/package.nix    | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/te/terminal-rain-lightning/package.nix

diff --git a/pkgs/by-name/te/terminal-rain-lightning/package.nix b/pkgs/by-name/te/terminal-rain-lightning/package.nix
new file mode 100644
index 000000000000..1aab2a10f52a
--- /dev/null
+++ b/pkgs/by-name/te/terminal-rain-lightning/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  ffmpeg,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "terminal-rain-lightning";
+  version = "0-unstable-2026-04-30";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rmaake1";
+    repo = "terminal-rain-lightning";
+    rev = "cc3aa19e1e9aec628a608b0ca6b7c475cce98c05";
+    hash = "sha256-GJvGnvo78l4RK2Y9ACbqOXHLQkNtIwIktbm/FK1vOcc=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  preFixup = ''
+    makeWrapperArgs+=("--prefix" "PATH" ":" "${lib.makeBinPath [ ffmpeg ]}")
+  '';
+
+  __structuredAttrs = true;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal-based ASCII rain and lightning animation";
+    homepage = "https://github.com/rmaake1/terminal-rain-lightning";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nicolas-goudry ];
+    mainProgram = "terminal-rain";
+  };
+})
