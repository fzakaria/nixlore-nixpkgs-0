From: "Joey" <joeykerp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] we10xos-cursors: init at 2026-01-02
Date: Sat, 03 Jan 2026 00:54:17 +0000
Message-ID: <476444.patch.b9c841935457@nixpkgs.nixlore.dev>
In-Reply-To: <476444@nixpkgs.nixlore.dev>
References: <476444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476444/commits/b9c841935457c3ce3e4eee3b0804f7bf7de0b873
X-GitHub-Login: spjoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we10xos-cursors: changed version number
---
 pkgs/by-name/we/we10xos-cursors/package.nix | 36 +++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/we/we10xos-cursors/package.nix

diff --git a/pkgs/by-name/we/we10xos-cursors/package.nix b/pkgs/by-name/we/we10xos-cursors/package.nix
new file mode 100644
index 000000000000..1cd40d2d65cd
--- /dev/null
+++ b/pkgs/by-name/we/we10xos-cursors/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "we10xos-cursors";
+  version = "0-unstable-2026-01-02";
+
+  src = fetchFromGitHub {
+    owner = "yeyushengfan258";
+    repo = "We10XOS-cursors";
+    rev = "b971891cc016ba780af791ac9872a15406695ad8";
+    hash = "sha256-dy6gA2jZa0pxwXDnc3ckxWd01k2UG0EWG8hoeU5T28Y=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons/We10XOS
+    cp -r $src/dist/* $out/share/icons/We10XOS/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "We10XOS cursors for linux desktops";
+    homepage = "https://github.com/yeyushengfan258/We10XOS-cursors";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+}
