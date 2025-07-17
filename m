From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] laigter: init at 1.12.1
Date: Thu, 17 Jul 2025 12:29:41 +0000
Message-ID: <426087.patch.3a46a7ad6424@nixpkgs.nixlore.dev>
In-Reply-To: <426087@nixpkgs.nixlore.dev>
References: <426087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426087/commits/3a46a7ad6424d13ece5f52c058d706ccb7932369
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was evaluating options for generating normal maps for 2D sprites and
stumbled on Laigter (which exactly does that). Since I wasn't able to
"nix run" it, I decided to make sure I can do that in the future :)

Signed-off-by: aszlig <aszlig@nix.build>
---
 pkgs/by-name/la/laigter/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/la/laigter/package.nix

diff --git a/pkgs/by-name/la/laigter/package.nix b/pkgs/by-name/la/laigter/package.nix
new file mode 100644
index 000000000000..690b46a3b18e
--- /dev/null
+++ b/pkgs/by-name/la/laigter/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "laigter";
+  version = "1.12.1";
+
+  src = fetchFromGitHub {
+    owner = "azagaya";
+    repo = "laigter";
+    tag = finalAttrs.version;
+    hash = "sha256-1QSvUTOKKKx4LVHezYzXs8Z7IAYLSTzuEt0RA37T6UU";
+  };
+
+  strictDeps = true;
+  buildInputs = [ qt6.qtbase ];
+  nativeBuildInputs = [
+    qt6.qmake
+    qt6.wrapQtAppsHook
+  ];
+  enableParallelBuilding = true;
+
+  qmakeFlags = [
+    # XXX: Qmake assumes that "lrelease" is in "${qt6.qtbase}/bin", so we need
+    # to override the location.
+    # Issue: https://github.com/NixOS/nixpkgs/issues/214765
+    "QT_TOOL.lrelease.binary=${lib.getDev qt6.qttools}/bin/lrelease"
+  ];
+
+  meta = {
+    description = "Automatic normal map generator for sprites";
+    changelog = with finalAttrs.src; "${meta.homepage}/releases/tag/${tag}";
+    homepage = "https://azagaya.itch.io/laigter";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "laigter";
+    maintainers = [ lib.maintainers.aszlig ];
+  };
+})
