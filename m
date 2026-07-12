From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gradlew-fdroid: init at 0.0.1-unstable-2026-06-06
Date: Sun, 12 Jul 2026 11:42:29 +0000
Message-ID: <541022.patch.d0b67c833074@nixpkgs.nixlore.dev>
In-Reply-To: <541022@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022/commits/d0b67c8330744d657d52836919d8de78e8c5417a
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: linsui <36977733+linsui@users.noreply.github.com>

Assisted-by: OpenAI Codex, GPT-5
---
 pkgs/by-name/gr/gradlew-fdroid/package.nix | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/gr/gradlew-fdroid/package.nix

diff --git a/pkgs/by-name/gr/gradlew-fdroid/package.nix b/pkgs/by-name/gr/gradlew-fdroid/package.nix
new file mode 100644
index 000000000000..7318cdb15619
--- /dev/null
+++ b/pkgs/by-name/gr/gradlew-fdroid/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitLab,
+  python3Packages,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "gradlew-fdroid";
+  version = "0-unstable-2026-06-06";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "fdroid";
+    repo = "gradlew-fdroid";
+    rev = "9f31b7ee881e46a5d7d234406c14e5e474bc5fc4";
+    hash = "sha256-ONBoQBgkWY0hfRy5Qlz87eYG5ORcI1XEDGTY4oKu5HE=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  # The test suite downloads and executes Gradle distributions.
+  doCheck = false;
+
+  nativeBuildInputs = [
+    # needed for importing gradlew
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "gradlew" ];
+
+  meta = {
+    description = "Reimplementation of the Gradle wrapper script";
+    homepage = "https://gitlab.com/fdroid/gradlew-fdroid";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ linsui ];
+    mainProgram = "gradlew-fdroid";
+  };
+})
