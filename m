From: "Spenser Truex" <truex@equwal.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] http-collect: init at 1.0.0
Date: Fri, 09 Oct 2026 13:41:12 +0000
Message-ID: <572131.patch.fe8b096fe8ae@nixpkgs.nixlore.dev>
In-Reply-To: <572131@nixpkgs.nixlore.dev>
References: <572131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572131/commits/fe8b096fe8aee2af55579b3c9e4dc9790e0aeb5c
X-GitHub-Login: equwal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ht/http-collect/package.nix | 38 ++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ht/http-collect/package.nix

diff --git a/pkgs/by-name/ht/http-collect/package.nix b/pkgs/by-name/ht/http-collect/package.nix
new file mode 100644
index 000000000000..1297803eb5a5
--- /dev/null
+++ b/pkgs/by-name/ht/http-collect/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "http-collect";
+  version = "1.0.0";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "equwal";
+    repo = "sh";
+    tag = "v${version}";
+    hash = "sha256-7ZkH7xSTaEuPdtP/LI5vHKCfovVilEEohgIOnzFntCk=";
+  };
+
+  dependencies = with python3Packages; [
+    flask
+    qrcode
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 http-collect -t $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Serve a secret URL and QR code where a phone uploads files and text";
+    homepage = "https://github.com/equwal/sh";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    mainProgram = "http-collect";
+    platforms = lib.platforms.unix;
+  };
+}
