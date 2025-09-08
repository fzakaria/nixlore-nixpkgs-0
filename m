From: "sugar" <sugar@sugar.lgbt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iocaine: init at 2.5.1
Date: Mon, 08 Sep 2025 07:48:59 +0000
Message-ID: <441137.patch.8a9fa0f5e3d3@nixpkgs.nixlore.dev>
In-Reply-To: <441137@nixpkgs.nixlore.dev>
References: <441137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441137/commits/8a9fa0f5e3d37ec8330d175bdf384949ffff69b7
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iocaine/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/io/iocaine/package.nix

diff --git a/pkgs/by-name/io/iocaine/package.nix b/pkgs/by-name/io/iocaine/package.nix
new file mode 100644
index 000000000000..94d2822207dd
--- /dev/null
+++ b/pkgs/by-name/io/iocaine/package.nix
@@ -0,0 +1,32 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "iocaine";
+  version = "2.5.1";
+
+  src = fetchFromGitea {
+    domain = "git.madhouse-project.org";
+    owner = "iocaine";
+    repo = "iocaine";
+    tag = "iocaine-${version}";
+    hash = "sha256-213QLpGBKSsT9r8O27PyMom5+OGPz0VtRBevxswISZA=";
+  };
+
+  cargoHash = "sha256-EgPGDlJX/m+v3f/tGIO+saGHoYrtiWLZuMlXEvsgnxE=";
+
+  meta = {
+    description = "Deadliest poison known to AI";
+    homepage = "https://iocaine.madhouse-project.org/";
+    changelog = "https://git.madhouse-project.org/iocaine/iocaine/src/tag/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sugar700 ];
+    mainProgram = "iocaine";
+    # Lacking OS access to fix, and upstream doesn't support macOS.
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
