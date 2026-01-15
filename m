From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grummage: init at 2.0.0
Date: Thu, 15 Jan 2026 05:44:31 +0000
Message-ID: <480257.patch.e2ef7f2fb093@nixpkgs.nixlore.dev>
In-Reply-To: <480257@nixpkgs.nixlore.dev>
References: <480257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480257/commits/e2ef7f2fb093a562d0ae79b122f4c03940764da0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://github.com/popey/grummage
Tested with: https://github.com/CortezFrazierJr/my_recipe_book/blob/main/sampleCycloneDX.json

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 0d23ad854ffb1fdb9276d9cf97c69251f1c21bf5)
---
 pkgs/by-name/gr/grummage/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/gr/grummage/package.nix

diff --git a/pkgs/by-name/gr/grummage/package.nix b/pkgs/by-name/gr/grummage/package.nix
new file mode 100644
index 000000000000..909469f9558d
--- /dev/null
+++ b/pkgs/by-name/gr/grummage/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  grype,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "grummage";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "popey";
+    repo = "grummage";
+    tag = "v${version}";
+    hash = "sha256-K5/k4wSl2Ary9McPaK+T6nHqvIULuUcB3emJ7EibQrs=";
+  };
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  dependencies = [
+    python3Packages.textual
+  ];
+
+  makeWrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ grype ]}" ];
+
+  # no included tests or version flag
+  doCheck = false;
+
+  meta = {
+    description = "Interactive terminal frontend to Grype";
+    homepage = "https://github.com/popey/grummage";
+    changelog = "https://github.com/popey/grummage/releases/tag/${src.tag}";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    license = lib.licenses.mit;
+    mainProgram = "grummage";
+  };
+}
