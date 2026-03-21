From: "Daniel Cooper" <stacksparrow4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jwt_tool: init at 2.3.0
Date: Sat, 21 Mar 2026 21:38:38 +0000
Message-ID: <502043.patch.500d95ecc298@nixpkgs.nixlore.dev>
In-Reply-To: <502043@nixpkgs.nixlore.dev>
References: <502043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502043/commits/500d95ecc298f385813fae5c124c5f5c39163c7b
X-GitHub-Login: stacksparrow4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwt_tool/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/jw/jwt_tool/package.nix

diff --git a/pkgs/by-name/jw/jwt_tool/package.nix b/pkgs/by-name/jw/jwt_tool/package.nix
new file mode 100644
index 000000000000..4c3ed949b9ef
--- /dev/null
+++ b/pkgs/by-name/jw/jwt_tool/package.nix
@@ -0,0 +1,40 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "jwt_tool";
+  version = "2.3.0";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "ticarpi";
+    repo = "jwt_tool";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hro7Big55b26BW3hyr8pE7f8vq/ley+M4Yiuk9SJObg=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    termcolor
+    cprint
+    pycryptodomex
+    requests
+    ratelimit
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D jwt_tool.py "$out"/bin/jwt_tool
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Toolkit for testing, tweaking and cracking JSON Web Tokens";
+    mainProgram = "jwt_tool";
+    homepage = "https://github.com/ticarpi/jwt_tool";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ stacksparrow4 ];
+  };
+})
