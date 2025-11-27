From: "nusendra" <admin@nusendra.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmdman: init at 0.1.0
Date: Thu, 27 Nov 2025 05:54:44 +0000
Message-ID: <465505.patch.e8560b091eb3@nixpkgs.nixlore.dev>
In-Reply-To: <465505@nixpkgs.nixlore.dev>
References: <465505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465505/commits/e8560b091eb35481c54398f4a3767aff6756b36f
X-GitHub-Login: nusendra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmdman/default.nix |  2 ++
 pkgs/by-name/cm/cmdman/package.nix | 27 +++++++++++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/cm/cmdman/default.nix
 create mode 100644 pkgs/by-name/cm/cmdman/package.nix

diff --git a/pkgs/by-name/cm/cmdman/default.nix b/pkgs/by-name/cm/cmdman/default.nix
new file mode 100644
index 000000000000..10f7428a4fc0
--- /dev/null
+++ b/pkgs/by-name/cm/cmdman/default.nix
@@ -0,0 +1,2 @@
+{ callPackage }:
+callPackage ./package.nix { }
diff --git a/pkgs/by-name/cm/cmdman/package.nix b/pkgs/by-name/cm/cmdman/package.nix
new file mode 100644
index 000000000000..d02ed949af5f
--- /dev/null
+++ b/pkgs/by-name/cm/cmdman/package.nix
@@ -0,0 +1,27 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "cmdman";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "nusendra";
+    repo = "cmdman";
+    rev = "v0.1.0";
+    hash = "sha256-e0DY9PHm3i+96d6s9VLQemwLAXkBqQCKB+3I4Il6zyI=";
+  };
+
+  cargoHash = "sha256-vFmnllS5LcyqRSc9VsI1PbYPxwnIB1gjYx/a7nHIq6Y=";
+
+  meta = with lib; {
+    description = "A CLI tool to save, manage, and execute custom commands with named aliases";
+    homepage = "https://github.com/nusendra/cmdman";
+    changelog = "https://github.com/nusendra/cmdman/releases/tag/v0.1.0";
+    license = licenses.mit;
+    maintainers = [ ];
+    mainProgram = "cmdman";
+  };
+}
