From: "mmkaram" <mahdykaram@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dedoc: init at 0.2.8
Date: Sat, 18 Oct 2025 22:51:53 +0000
Message-ID: <453352.patch.7729ef2cb3f7@nixpkgs.nixlore.dev>
In-Reply-To: <453352@nixpkgs.nixlore.dev>
References: <453352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453352/commits/7729ef2cb3f798032b33a73f732fd3b3513d0617
X-GitHub-Login: mmkaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dedoc/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/de/dedoc/package.nix

diff --git a/pkgs/by-name/de/dedoc/package.nix b/pkgs/by-name/de/dedoc/package.nix
new file mode 100644
index 000000000000..4a08ff70ab59
--- /dev/null
+++ b/pkgs/by-name/de/dedoc/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dedoc";
+  version = "0.2.8";
+
+  src = fetchFromGitHub {
+    owner = "toiletbril";
+    repo = "dedoc";
+    rev = "1a889de59d642f6b82036b21d0f0f058d8acf9cc";
+    hash = "sha256-NCXsinihB/86SgRzER7UfQ6ZbpmyuJowo7fi84PYGfE=";
+  };
+
+  cargoHash = "sha256-NrHWr+uaCxXBUy+DWO9XlAESchXuArLIbpvlua8rB+g=";
+
+  meta = {
+    description = "Terminal based viewer for DevDocs";
+    homepage = "https://github.com/toiletbril/dedoc";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ mmkaram ];
+    mainProgram = "dedoc";
+  };
+})
