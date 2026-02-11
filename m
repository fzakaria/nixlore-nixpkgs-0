From: "PedroBrantes" <58346706+PedroBrantes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mcp-gateway: init at 1.2.0
Date: Wed, 11 Feb 2026 01:50:10 +0000
Message-ID: <489276.patch.9435246299cd@nixpkgs.nixlore.dev>
In-Reply-To: <489276@nixpkgs.nixlore.dev>
References: <489276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489276/commits/9435246299cde8ebcec44b55938da3300fab4f44
X-GitHub-Login: pedrobrantes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-gateway/package.nix | 51 +++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-gateway/package.nix

diff --git a/pkgs/by-name/mc/mcp-gateway/package.nix b/pkgs/by-name/mc/mcp-gateway/package.nix
new file mode 100644
index 000000000000..0d74bce1a9e3
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-gateway/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "mcp-gateway";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "lasso-security";
+    repo = "mcp-gateway";
+    tag = "v${version}";
+    hash = "sha256-5ShgcMWkV2tRceOK4mru3UX7ykYAdfhcdziYzAYho8A=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"License :: OSI Approved :: MIT License",' "" \
+      --replace-fail 'version = "1.1.0"' 'version = "${version}"'
+
+    substituteInPlace mcp_gateway/gateway.py \
+      --replace-fail ', version="1.0.0"' ""
+  '';
+
+  build-system = [
+    python3Packages.setuptools
+    python3Packages.wheel
+  ];
+
+  dependencies = with python3Packages; [
+    beautifulsoup4
+    mcp
+    requests
+    presidio-analyzer
+    presidio-anonymizer
+    xetrack
+    en_core_web_lg
+  ];
+
+  meta = {
+    description = "Security-first Model Context Protocol gateway";
+    homepage = "https://github.com/lasso-security/mcp-gateway";
+    changelog = "https://github.com/lasso-security/mcp-gateway/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ brantes ];
+    mainProgram = "mcp-gateway";
+  };
+}
\ No newline at end of file
