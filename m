From: "Hamid" <hamidr.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ladybugdb: init at 0.14.1
Date: Tue, 27 Jan 2026 17:16:07 +0000
Message-ID: <484447.patch.db8c494cd69f@nixpkgs.nixlore.dev>
In-Reply-To: <484447@nixpkgs.nixlore.dev>
References: <484447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484447/commits/db8c494cd69f7fe7a5979a324a7fa5c1243db207
X-GitHub-Login: hamidr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybugdb/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/la/ladybugdb/package.nix

diff --git a/pkgs/by-name/la/ladybugdb/package.nix b/pkgs/by-name/la/ladybugdb/package.nix
new file mode 100644
index 000000000000..bcf383483450
--- /dev/null
+++ b/pkgs/by-name/la/ladybugdb/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  ninja,
+  python3,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ladybugdb";
+  version = "0.14.1";
+
+  src = fetchFromGitHub {
+    owner = "LadybugDB";
+    repo = "ladybug";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Tq7a7XOKoxe0/cdZehNAEX4ENHIjMFdBBARNzZiuMM8=";
+  };
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    python3
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/lbug";
+  doInstallCheck = true;
+
+  meta = {
+    changelog = "https://github.com/LadybugDB/ladybug/releases/tag/${finalAttrs.src.tag}";
+    description = "Embeddable property graph database management system (fork of Kuzu)";
+    homepage = "https://ladybugdb.com/";
+    license = lib.licenses.mit;
+    mainProgram = "lbug";
+    maintainers = with lib.maintainers; [ hamidr ];
+    platforms = lib.platforms.all;
+  };
+})
