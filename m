From: "eli n chokeir" <ltpie12345+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lazymake: init at 0.2.0
Date: Wed, 14 Jan 2026 00:48:44 +0000
Message-ID: <479887.patch.63fef373bf74@nixpkgs.nixlore.dev>
In-Reply-To: <479887@nixpkgs.nixlore.dev>
References: <479887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479887/commits/63fef373bf7408066ec367ee02494897c33a67e7
X-GitHub-Login: ltpie123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazymake/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/la/lazymake/package.nix

diff --git a/pkgs/by-name/la/lazymake/package.nix b/pkgs/by-name/la/lazymake/package.nix
new file mode 100644
index 000000000000..101c21edbdc3
--- /dev/null
+++ b/pkgs/by-name/la/lazymake/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "lazymake";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "rshelekhov";
+    repo = "lazymake";
+    rev = "v${version}";
+    hash = "sha256-fEAU3ehb4ClsJiKknDcZMik0ux5zyYU+JoAfEpwNUe8=";
+  };
+
+  vendorHash = "sha256-X/n7eoughxIP42JcLfifnbyqjYzRQBGsQvvCvFElotY=";
+
+  subPackages = [ "cmd/lazymake" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  meta = {
+    description = "Modern TUI for Makefiles with interactive target selection and dependency visualization";
+    longDescription = ''
+      Lazymake is a terminal UI for browsing and running Makefile targets.
+      Features include fuzzy search, execution history, dependency graphs,
+      variable inspection, syntax highlighting, safety warnings, and
+      performance tracking.
+    '';
+    homepage = "https://github.com/rshelekhov/lazymake";
+    changelog = "https://github.com/rshelekhov/lazymake/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "lazymake";
+    platforms = lib.platforms.unix;
+  };
+}
