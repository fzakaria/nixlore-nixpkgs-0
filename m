From: "Clover Ison" <clover@isons.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minefair: init at 1.5.0
Date: Tue, 19 Aug 2025 16:55:29 +0000
Message-ID: <435044.patch.47fd2277580b@nixpkgs.nixlore.dev>
In-Reply-To: <435044@nixpkgs.nixlore.dev>
References: <435044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435044/commits/47fd2277580b4e4efa957cb13021ca55311bbb0a
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minefair/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/mi/minefair/package.nix

diff --git a/pkgs/by-name/mi/minefair/package.nix b/pkgs/by-name/mi/minefair/package.nix
new file mode 100644
index 000000000000..2fc84795abb9
--- /dev/null
+++ b/pkgs/by-name/mi/minefair/package.nix
@@ -0,0 +1,25 @@
+{
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "minefair";
+  version = "1.5.0";
+  src = fetchFromGitHub {
+    owner = "LyricLy";
+    repo = "minefair";
+    tag = finalAttrs.version;
+    hash = "sha256-gABgSjS+ZhzmWJsCbbWMFstFAoTJ+Yc159CCo5nhYBc=";
+  };
+  cargoHash = "sha256-s4Wlp3IUPDuArf9N+9qWZH7JjQeczYi1phpUs7SNUd4=";
+
+  meta = {
+    description = "Fair and infinite implementation of Minesweeper";
+    homepage = "https://github.com/LyricLy/minefair";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.pyrotelekinetic ];
+    mainProgram = "minefair";
+  };
+})
