From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rnsh: init at 0.1.5
Date: Fri, 01 Aug 2025 13:44:28 +0000
Message-ID: <430126.patch.40a1c2ea56bc@nixpkgs.nixlore.dev>
In-Reply-To: <430126@nixpkgs.nixlore.dev>
References: <430126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430126/commits/40a1c2ea56bc7ece65f7aac818961f1ac42ea749
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rnsh/package.nix | 37 ++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/rn/rnsh/package.nix

diff --git a/pkgs/by-name/rn/rnsh/package.nix b/pkgs/by-name/rn/rnsh/package.nix
new file mode 100644
index 000000000000..b676ba2915bc
--- /dev/null
+++ b/pkgs/by-name/rn/rnsh/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "rnsh";
+  version = "0.1.5";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "acehoss";
+    repo = pname;
+    tag = "release/v${version}";
+    hash = "sha256-Dog5InfCRCxqe9pXpCAPdqGbEz2SvNOGq4BvR8oM05o=";
+  };
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  dependencies = with python3Packages; [ rns ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/acehoss/rnsh";
+    changelog = "https://github.com/acehoss/rnsh/releases/tag/${src.tag}";
+    description = "Command-line utility that facilitates shell sessions over Reticulum";
+    mainProgram = "rnsh";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ qbit ];
+  };
+}
