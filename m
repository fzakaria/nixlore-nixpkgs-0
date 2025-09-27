From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash2048: init at 1.0
Date: Sat, 27 Sep 2025 13:00:02 +0000
Message-ID: <446635.patch.8f653bab8ca2@nixpkgs.nixlore.dev>
In-Reply-To: <446635@nixpkgs.nixlore.dev>
References: <446635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446635/commits/8f653bab8ca27970c0ffde9469f359ca8de47668
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bash2048/package.nix | 57 ++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ba/bash2048/package.nix

diff --git a/pkgs/by-name/ba/bash2048/package.nix b/pkgs/by-name/ba/bash2048/package.nix
new file mode 100644
index 000000000000..a30d5f27e543
--- /dev/null
+++ b/pkgs/by-name/ba/bash2048/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  bash,
+  bc,
+  coreutils,
+  fetchFromGitHub,
+  gnugrep,
+  makeWrapper,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bash2048";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "JosefZIla";
+    repo = "bash2048";
+    tag = finalAttrs.version;
+    hash = "sha256-iSNW+S6e3HZc1b3xiyVNfBwwjrTI1riD5MYQLrok4q0=";
+  };
+
+  strictDeps = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ bash ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 bash2048.sh $out/bin/bash2048
+
+    wrapProgram $out/bin/bash2048 \
+      --set PATH ${
+        lib.makeBinPath [
+          bc
+          coreutils
+          gnugrep
+          ncurses
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Bash implementation of 2048 game";
+    homepage = "https://github.com/JosefZIla/bash2048";
+    license = lib.licenses.unlicense;
+    mainProgram = "bash2048";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+})
