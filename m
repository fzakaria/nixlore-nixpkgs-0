From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sxbar: init at 1.0
Date: Sat, 21 Nov 2026 06:41:08 +0000
Message-ID: <591188.patch.bacb9f48d9a7@nixpkgs.nixlore.dev>
In-Reply-To: <591188@nixpkgs.nixlore.dev>
References: <591188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591188/commits/bacb9f48d9a7a9f18ee74abb8cf98abad1ab9472
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode GPT-5.6 Luna Fast
---
 pkgs/by-name/sx/sxbar/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/sx/sxbar/package.nix

diff --git a/pkgs/by-name/sx/sxbar/package.nix b/pkgs/by-name/sx/sxbar/package.nix
new file mode 100644
index 000000000000..2a0666400485
--- /dev/null
+++ b/pkgs/by-name/sx/sxbar/package.nix
@@ -0,0 +1,44 @@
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
+  src = fetchFromGitHub {
+    owner = "uint23";
+    repo = "sxbar";
+    tag = "v1.0";
+    hash = "sha256-wAOTUUpMAnnvFOQKgs7BCAg+CurrpY1bQL8hW3DMPps=";
+  };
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
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ r1w1s1 ];
+    mainProgram = "sxbar";
+    platforms = lib.platforms.linux;
+  };
+}
