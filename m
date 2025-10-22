From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linstor-client: init at 1.26.1
Date: Wed, 22 Oct 2025 17:27:19 +0000
Message-ID: <454617.patch.1057f32412e3@nixpkgs.nixlore.dev>
In-Reply-To: <454617@nixpkgs.nixlore.dev>
References: <454617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454617/commits/1057f32412e37df5c366c880db50bb956923a3d2
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linstor-client/package.nix | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/li/linstor-client/package.nix

diff --git a/pkgs/by-name/li/linstor-client/package.nix b/pkgs/by-name/li/linstor-client/package.nix
new file mode 100644
index 000000000000..f9b22f8e8109
--- /dev/null
+++ b/pkgs/by-name/li/linstor-client/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "linstor-client";
+  version = "1.26.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LINBIT";
+    repo = "linstor-client";
+    tag = "v${version}";
+    hash = "sha256-QEP3YLmBwvNvUcU/OLPgkb2O9tguOngYVj0HRhIGd0A=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  dependencies = [
+    python3.pkgs.linstor-api-py
+  ];
+
+  pythonImportsCheck = [
+    "linstor_client"
+  ];
+
+  meta = {
+    description = "Python client for LINSTOR";
+    homepage = "https://github.com/LINBIT/linstor-client";
+    changelog = "https://github.com/LINBIT/linstor-client/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+    mainProgram = "linstor-client";
+  };
+}
