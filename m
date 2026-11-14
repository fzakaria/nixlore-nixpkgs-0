From: "Nader Hajlaoui" <hajlaoui.nader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoomer: init at 0.1.1
Date: Sat, 14 Nov 2026 10:16:41 +0000
Message-ID: <588055.patch.d1100751e766@nixpkgs.nixlore.dev>
In-Reply-To: <588055@nixpkgs.nixlore.dev>
References: <588055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588055/commits/d1100751e7663933cf9fdd5b6f4cc9f9e315f8f5
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/by-name/zo/zoomer/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/zo/zoomer/package.nix

diff --git a/pkgs/by-name/zo/zoomer/package.nix b/pkgs/by-name/zo/zoomer/package.nix
new file mode 100644
index 000000000000..bc4be13f97b3
--- /dev/null
+++ b/pkgs/by-name/zo/zoomer/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  darwin,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zoomer";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "naderhaj";
+    repo = "zoomer-mac";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-q6eHMYIieViUNCZpG2Njcbomo2y78zNTzgoi5u1LYdQ=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ darwin.sigtool ];
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = {
+    description = "Tiny screen magnifier for macOS, zooming toward the cursor with a scroll shortcut";
+    homepage = "https://github.com/naderhaj/zoomer-mac";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ naderhaj ];
+    mainProgram = "zoomer";
+    platforms = [ "aarch64-darwin" ];
+  };
+})
