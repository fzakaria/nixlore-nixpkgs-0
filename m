From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sxbar: init at 1.0
Date: Sat, 21 Nov 2026 06:41:08 +0000
Message-ID: <591188.patch.5fcadcf4b760@nixpkgs.nixlore.dev>
In-Reply-To: <591188@nixpkgs.nixlore.dev>
References: <591188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591188/commits/5fcadcf4b760c969159a16af233173ebbae4ceb4
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode GPT-5.6 Luna Fast
---
 pkgs/by-name/sx/sxbar/package.nix | 52 +++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/sx/sxbar/package.nix

diff --git a/pkgs/by-name/sx/sxbar/package.nix b/pkgs/by-name/sx/sxbar/package.nix
new file mode 100644
index 000000000000..2113edcac794
--- /dev/null
+++ b/pkgs/by-name/sx/sxbar/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libx11,
+  libxinerama,
+  libxft,
+  freetype,
+  fontconfig,
+  pkg-config,
+}:
+
+stdenv.mkDerivation {
+  pname = "sxbar";
+  version = "1.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "uint23";
+    repo = "sxbar";
+    tag = "v1.0";
+    hash = "sha256-wAOTUUpMAnnvFOQKgs7BCAg+CurrpY1bQL8hW3DMPps=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/parser.c \
+      --replace-fail '"/usr/local/share/sxbarc"' "\"$out/share/sxbarc\""
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libx11
+    libxinerama
+    libxft
+    freetype
+    fontconfig
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "The simple, yet powerful, status bar for Xorg";
+    homepage = "https://github.com/uint23/sxbar";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ r1w1s1 ];
+    mainProgram = "sxbar";
+    platforms = lib.platforms.linux;
+  };
+}
