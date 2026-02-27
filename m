From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freedoom: init at 0.13.0
Date: Fri, 27 Feb 2026 06:37:00 +0000
Message-ID: <494611.patch.81ab35b8e7f9@nixpkgs.nixlore.dev>
In-Reply-To: <494611@nixpkgs.nixlore.dev>
References: <494611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494611/commits/81ab35b8e7f9fead35db0fdd99a994de7bcd947a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freedoom/package.nix | 57 ++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/fr/freedoom/package.nix

diff --git a/pkgs/by-name/fr/freedoom/package.nix b/pkgs/by-name/fr/freedoom/package.nix
new file mode 100644
index 000000000000..4d9753f1bf38
--- /dev/null
+++ b/pkgs/by-name/fr/freedoom/package.nix
@@ -0,0 +1,57 @@
+{
+  asciidoc,
+  asciidoctor,
+  deutex,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  python3,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "freedoom";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "freedoom";
+    repo = "freedoom";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uOLyh/epVxv3/N+6P1glBX1ZkGWzHWGaERYZRSL/3AU=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    (python3.withPackages (ps: with ps; [ pillow ]))
+    asciidoc
+    asciidoctor
+    deutex
+  ];
+
+  preBuild = ''
+    patchShebangs .
+  '';
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Game based on the Doom engine";
+    longDescription = ''
+      Freedoom is a complete, free content first person shooter game,
+      based on the Doom engine.
+
+      Freedoom is not a program - rather, it consists of the levels,
+      artwork, sound effects and music that make up the game.  To play
+      Freedoom, [it must be paired with an
+      engine](https://github.com/freedoom/freedoom#How-to-play) that
+      can play it.
+    '';
+    homepage = "https://freedoom.github.io";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ yiyu ];
+    platforms = lib.platforms.all;
+  };
+})
