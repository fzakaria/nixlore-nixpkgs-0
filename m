From: =?utf-8?q?O=C4=9Fuzhan_=C3=96zkaya?= <ozkaya.ogzhn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urbanist: init at 1.330
Date: Wed, 11 Nov 2026 09:26:40 +0000
Message-ID: <586631.patch.b0a3770478c2@nixpkgs.nixlore.dev>
In-Reply-To: <586631@nixpkgs.nixlore.dev>
References: <586631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586631/commits/b0a3770478c23564ecae2b6459d9e841d1567fe2
X-GitHub-Login: ozozka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urbanist/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ur/urbanist/package.nix

diff --git a/pkgs/by-name/ur/urbanist/package.nix b/pkgs/by-name/ur/urbanist/package.nix
new file mode 100644
index 000000000000..70cfbbd2f2fe
--- /dev/null
+++ b/pkgs/by-name/ur/urbanist/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "urbanist";
+  version = "1.330";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "https://github.com/coreyhu/Urbanist/releases/download/${finalAttrs.version}/Urbanist-fonts.zip";
+    hash = "sha256-XkdiTq1OsZ3HrbPVHMht9JTQtqvp+txIPvJYYRffrmQ=";
+  };
+
+  sourceRoot = "source/Urbanist-fonts/fonts";
+
+  nativeBuildInputs = [ installFonts ];
+  dontInstallWebfonts = true;
+
+  meta = {
+    homepage = "https://github.com/coreyhu/Urbanist";
+    description = "Low-contrast, geometric sans-serif inspired by Modernist design and typography";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ozozka ];
+  };
+})
