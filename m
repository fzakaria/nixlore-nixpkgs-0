From: "Passeriform" <bhardwajutkarsh.ub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostline-cursor-theme: init at 1.1
Date: Wed, 01 Apr 2026 23:20:40 +0000
Message-ID: <505849.patch.a028988cde34@nixpkgs.nixlore.dev>
In-Reply-To: <505849@nixpkgs.nixlore.dev>
References: <505849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505849/commits/a028988cde34931aa94ccb6a4bddd766acb0d542
X-GitHub-Login: Passeriform
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../gh/ghostline-cursor-theme/package.nix     | 30 +++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghostline-cursor-theme/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4432311f920d..a9ff48769ec5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20751,6 +20751,12 @@
     githubId = 6931743;
     name = "pasqui23";
   };
+  passeriform = {
+    email = "bhardwajutkarsh.ub@gmail.com";
+    github = "Passeriform";
+    githubId = 32395996;
+    name = "Passeriform";
+  };
   passivelemon = {
     email = "jeremyseber@gmail.com";
     github = "PassiveLemon";
diff --git a/pkgs/by-name/gh/ghostline-cursor-theme/package.nix b/pkgs/by-name/gh/ghostline-cursor-theme/package.nix
new file mode 100644
index 000000000000..e12ccc4abe6f
--- /dev/null
+++ b/pkgs/by-name/gh/ghostline-cursor-theme/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ghostline-cursor-theme";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "patinhooh";
+    repo = "ghostline-cursor-theme";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-emllRxawCKiTSseCuoAARs2bG7niyvJU762Y4bDijOQ=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/icons/Ghostline\ Dark
+    mv linux/dark/{cursors,index.theme} $out/share/icons/Ghostline\ Dark
+  '';
+
+  meta = {
+    description = "Ghostline Cursor theme";
+    homepage = "https://github.com/patinhooh/ghostline-cursor-theme";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ passeriform ];
+  };
+})
