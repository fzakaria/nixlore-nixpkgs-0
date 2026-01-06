From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gradlew-fdroid: init at 0.0.1-unstable-2026-01-07
Date: Tue, 06 Jan 2026 18:33:07 +0000
Message-ID: <477514.patch.7899b4850fe2@nixpkgs.nixlore.dev>
In-Reply-To: <477514@nixpkgs.nixlore.dev>
References: <477514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477514/commits/7899b4850fe2efac4af7c6acba3c5c10bf24822e
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradlew-fdroid/package.nix | 31 ++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/gr/gradlew-fdroid/package.nix

diff --git a/pkgs/by-name/gr/gradlew-fdroid/package.nix b/pkgs/by-name/gr/gradlew-fdroid/package.nix
new file mode 100644
index 000000000000..c4edfa97268f
--- /dev/null
+++ b/pkgs/by-name/gr/gradlew-fdroid/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitLab,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "gradlew-fdroid";
+  version = "0.0.1-unstable-2026-01-07";
+
+  src = fetchFromGitLab {
+    owner = "fdroid";
+    repo = "gradlew-fdroid";
+    rev = "996b7829f40f33317d33c1b6ddcffcf976bd6181";
+    hash = "sha256-aQoQ1Js5Wqj2Gp10+66c/esdEjrCNYgbh6HYVwhYiEY=";
+  };
+
+  pyproject = true;
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  meta = {
+    homepage = "https://gitlab.com/fdroid/gradlew-fdroid";
+    description = "Reimplementation of gradlew script";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ linsui ];
+    mainProgram = "gradlew-fdroid";
+  };
+}
