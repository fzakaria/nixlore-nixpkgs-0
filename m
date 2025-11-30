From: "Alexandru Tocar" <alexandru.tocar@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-black-simplicity: init at 0-unstable-2021-11-23
Date: Sun, 30 Nov 2025 20:42:31 +0000
Message-ID: <466654.patch.f1c7af744de1@nixpkgs.nixlore.dev>
In-Reply-To: <466654@nixpkgs.nixlore.dev>
References: <466654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466654/commits/f1c7af744de101879fffa86074d69596ee7998e2
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fc/fcitx5-black-simplicity/package.nix    | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-black-simplicity/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-black-simplicity/package.nix b/pkgs/by-name/fc/fcitx5-black-simplicity/package.nix
new file mode 100644
index 000000000000..7aaf641ee0dc
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-black-simplicity/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "fcitx5-black-simplicity";
+  version = "0-unstable-2021-11-23";
+
+  src = fetchFromGitHub {
+    owner = "fuzakebito";
+    repo = "fcitx5-Black-Simplicity";
+    rev = "27e279c4e4f1c2318b19360367a0b9a5ef83efbb";
+    hash = "sha256-XWnYaUBwXDJwy4n37WKW3DEKkUdUEOFvR/8v5ibF96k=";
+  };
+
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -pv $out/share/fcitx5/themes/
+    cp -rv ./Black-Simplicity/ $out/share/fcitx5/themes/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = with lib; {
+    description = "Monochrome skin that gives a simpler look to fcitx5";
+    homepage = "https://github.com/fuzakebito/fcitx5-Black-Simplicity";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ alexandrutocar ];
+    platforms = platforms.all;
+  };
+}
