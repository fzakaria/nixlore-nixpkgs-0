From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprmod: deselect two tests broken by hyprland-schema 0.8
Date: Fri, 06 Nov 2026 20:47:24 +0000
Message-ID: <584150.patch.5110ff354f60@nixpkgs.nixlore.dev>
In-Reply-To: <584150@nixpkgs.nixlore.dev>
References: <584150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584150/commits/5110ff354f60f17d705c7d37e807e9851f06dc88
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hyprland-schema 0.8 ships the hyprland 0.57 catalog, where
scrolling:follow_focus is an int without bounds instead of a bool. two tests in
tests/test_schema.py still expect bounds on every int and a bool for every
depends_on parent, so bumping the schema breaks the hyprmod build.

the app itself copes: missing bounds fall back to defaults and dependent rows
check the parent for truthiness. the tests are relaxed upstream in
https://github.com/BlueManCZ/hyprmod/pull/106, which is not merged yet.

pytest runs directly under xvfb-run here, so disabledTests would not apply.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/hy/hyprmod/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyprmod/package.nix b/pkgs/by-name/hy/hyprmod/package.nix
index 8c5d67350faf..306ee76ca0a0 100644
--- a/pkgs/by-name/hy/hyprmod/package.nix
+++ b/pkgs/by-name/hy/hyprmod/package.nix
@@ -79,9 +79,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     export XDG_DATA_DIRS="$GSETTINGS_SCHEMAS_PATH''${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
   '';
 
+  # hyprland-schema 0.8 makes scrolling:follow_focus an unbounded int. these two
+  # tests still expect bounds on every int and a bool for every depends_on parent.
+  # upstream relaxes them in https://github.com/BlueManCZ/hyprmod/pull/106
   checkPhase = ''
     runHook preCheck
-    xvfb-run -s '-screen 0 1024x768x24' pytest
+    xvfb-run -s '-screen 0 1024x768x24' pytest \
+      --deselect tests/test_schema.py::TestNumericConstraints::test_int_has_min_max \
+      --deselect tests/test_schema.py::TestDependencies::test_depends_on_references_bool_option
     runHook postCheck
   '';
 
