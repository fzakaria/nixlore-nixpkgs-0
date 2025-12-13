From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grummage: init at 2.0.0
Date: Sat, 13 Dec 2025 22:38:25 +0000
Message-ID: <470556.patch.0d23ad854ffb@nixpkgs.nixlore.dev>
In-Reply-To: <470556@nixpkgs.nixlore.dev>
References: <470556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470556/commits/0d23ad854ffb1fdb9276d9cf97c69251f1c21bf5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://github.com/popey/grummage
Tested with: https://github.com/CortezFrazierJr/my_recipe_book/blob/main/sampleCycloneDX.json

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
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
