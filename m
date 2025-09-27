From: "Jack Leightcap" <jack@leightcap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uxn11: init at 1.0-unstable-2025-09-27
Date: Sat, 27 Sep 2025 23:24:52 +0000
Message-ID: <446791.patch.3c2cf5ac975c@nixpkgs.nixlore.dev>
In-Reply-To: <446791@nixpkgs.nixlore.dev>
References: <446791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446791/commits/3c2cf5ac975cb4f55047eddbc1ad0d998868b62f
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add the suite of emulators implemented in ~rabbits/uxn11
pick up maintanance of existing uxn package
---
 pkgs/by-name/ux/uxn/package.nix   |  2 +-
 pkgs/by-name/ux/uxn11/package.nix | 37 +++++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ux/uxn11/package.nix

diff --git a/pkgs/by-name/ux/uxn/package.nix b/pkgs/by-name/ux/uxn/package.nix
index c4cb7a984d37..308d72761715 100644
--- a/pkgs/by-name/ux/uxn/package.nix
+++ b/pkgs/by-name/ux/uxn/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://wiki.xxiivv.com/site/uxn.html";
     description = "Assembler and emulator for the Uxn stack machine";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ jleightcap ];
     mainProgram = "uxnemu";
     inherit (SDL2.meta) platforms;
   };
diff --git a/pkgs/by-name/ux/uxn11/package.nix b/pkgs/by-name/ux/uxn11/package.nix
new file mode 100644
index 000000000000..535bc15e21b7
--- /dev/null
+++ b/pkgs/by-name/ux/uxn11/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromSourcehut,
+  xorg,
+}:
+
+stdenv.mkDerivation {
+  pname = "uxn11";
+  version = "1.0-unstable-2025-09-27";
+
+  src = fetchFromSourcehut {
+    owner = "~rabbits";
+    repo = "uxn11";
+    rev = "3c16d2acecfe4784dfe75de520e6229fa809b634";
+    hash = "sha256-NKFaj/7V8S+W7c5v4uzPT9hpNHAmP/J7LGR6/0lQ3ds=";
+  };
+
+  buildInputs = [
+    xorg.libX11
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  strictDeps = true;
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://git.sr.ht/~rabbits/uxn11";
+    description = "X11 and standalone text-mode emulators for the Uxn virtual machine";
+    license = lib.licenses.mit;
+    mainProgram = "uxn11";
+    maintainers = with lib.maintainers; [ jleightcap ];
+    inherit (xorg.libX11.meta) platforms;
+  };
+}
