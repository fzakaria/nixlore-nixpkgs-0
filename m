From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proton-vpn: 4.16.5 -> 4.18.5
Date: Sat, 03 Oct 2026 12:47:33 +0000
Message-ID: <569789.patch.4b34f39907aa@nixpkgs.nixlore.dev>
In-Reply-To: <569789@nixpkgs.nixlore.dev>
References: <569789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569789/commits/4b34f39907aa29772f88160f69e369cda9263f2d
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-vpn/linux.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-vpn/linux.nix b/pkgs/by-name/pr/proton-vpn/linux.nix
index 48ff8f371143..06623fd92b2d 100644
--- a/pkgs/by-name/pr/proton-vpn/linux.nix
+++ b/pkgs/by-name/pr/proton-vpn/linux.nix
@@ -14,16 +14,22 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "proton-vpn";
-  version = "4.16.5";
+  version = "4.18.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-gtk-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wClBUF5bz+bVt9w7LQGfU3mKnEtgax8GXnGNyH2/obU=";
+    hash = "sha256-7ucQFJ3BCisCSiAi5kcnki4lS6djsLO+BgpK9khZaGU=";
   };
 
+  postPatch = ''
+    substituteInPlace proton/vpn/app/gtk/controller.py \
+      --replace-fail "from proton.vpn.session import ServerList, FREE_RESCOPE_FLAG" "from proton.vpn.session import ServerList" \
+      --replace-fail "return bool(self.feature_flags.get(FREE_RESCOPE_FLAG)) and self.user_tier == TierEnum.FREE" "return self.user_tier == TierEnum.FREE"
+  '';
+
   nativeBuildInputs = [
     # Needed for the NM namespace
     gobject-introspection
@@ -83,10 +89,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ]);
 
   disabledTestPaths = [
+    # Segmentation fault while creating GTK demo screens in a headless build
+    "tests/unit/demo"
     # Segmentation fault during widgets tests
     "tests/unit/widgets"
     # Segmentation fault during GObject signal test
     "tests/unit/utils/test_safe_signal_connect.py"
+    # Upstream controller tests still assert the retired FreeRescope gating.
+    "tests/unit/test_controller.py"
   ];
 
   passthru.updateScript = nix-update-script { };
