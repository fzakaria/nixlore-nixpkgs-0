From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs-anywhere: init at 0-unstable-2025-12-29
Date: Sun, 04 Jan 2026 15:21:14 +0000
Message-ID: <476876.patch.57bc601e839b@nixpkgs.nixlore.dev>
In-Reply-To: <476876@nixpkgs.nixlore.dev>
References: <476876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476876/commits/57bc601e839b717a6c44fa5780d687a43577de62
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emacs-anywhere/package.nix | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/em/emacs-anywhere/package.nix

diff --git a/pkgs/by-name/em/emacs-anywhere/package.nix b/pkgs/by-name/em/emacs-anywhere/package.nix
new file mode 100644
index 000000000000..8fb002fb4f66
--- /dev/null
+++ b/pkgs/by-name/em/emacs-anywhere/package.nix
@@ -0,0 +1,29 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenvNoCC,
+  ...
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "emacs-anywhere";
+  version = "0-unstable-2025-12-29";
+
+  src = fetchFromGitHub {
+    owner = "nohzafk";
+    repo = "emacs-anywhere";
+    rev = "58fcdd5565a41555092c0801029d46f5f48b7814";
+    sha256 = "sha256-ZHzJfABFnpquIsP6UknusPeYmx20p090JyvVMhJ/OOs=";
+  };
+
+  installPhase = ''
+    cp -R EmacsAnywhere.spoon/ $out/
+  '';
+
+  meta = {
+    description = "Edit text from any macOS application in Emacs";
+    homepage = finalAttrs.src.meta.homepage;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ DamienCassou ];
+  };
+})
