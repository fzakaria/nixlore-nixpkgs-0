From: "Bazyli Cyran" <bazyli@cyran.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrsync: init at 0.3
Date: Thu, 22 Jan 2026 20:10:45 +0000
Message-ID: <482790.patch.d48e98692ba4@nixpkgs.nixlore.dev>
In-Reply-To: <482790@nixpkgs.nixlore.dev>
References: <482790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482790/commits/d48e98692ba47b31625111003ed0be695eb455fa
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btrsync/package.nix | 35 +++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/bt/btrsync/package.nix

diff --git a/pkgs/by-name/bt/btrsync/package.nix b/pkgs/by-name/bt/btrsync/package.nix
new file mode 100644
index 000000000000..f19bb72ac51e
--- /dev/null
+++ b/pkgs/by-name/bt/btrsync/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  btrfs-progs,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "btrsync";
+  version = "0.3";
+  disable = python3Packages.pythonOlder "3.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "andreittr";
+    repo = "btrsync";
+    tag = "v${version}";
+    hash = "sha256-1LpHO70Yli9VG1UeqPZWM2qUMUbSbdgNP/r7FhUY/h4=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  propagatedBuildInputs = [ btrfs-progs ];
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  meta = {
+    description = "btrfs replication made easy";
+    homepage = "https://github.com/andreittr/btrsync";
+    changelog = "https://github.com/andreittr/btrsync/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "btrsync";
+    maintainers = with lib.maintainers; [ bcyran ];
+  };
+}
