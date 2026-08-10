From: "dimunyx" <botnarudumitru10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pkgs/by-name/bi: added bibata-modern-catppuccin-mocha-blue
Date: Mon, 10 Aug 2026 12:34:00 +0000
Message-ID: <551125.patch.35e1ba5710b1@nixpkgs.nixlore.dev>
In-Reply-To: <551125@nixpkgs.nixlore.dev>
References: <551125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551125/commits/35e1ba5710b19c6fb8c62744efe3dc0e11217f33
X-GitHub-Login: dimunyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix

diff --git a/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix b/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix
new file mode 100644
index 000000000000..d642d7904106
--- /dev/null
+++ b/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix
@@ -0,0 +1,29 @@
+{
+    lib,
+    stdenvNoCC,
+    fetchurl,
+}:
+
+stdenvNoCC.mkDerivation {
+    pname = "bibata-modern-catppuccin-mocha-blue";
+    version = "unstable-2026-08-10";
+
+    src = fetchurl {
+      url =
+      "https://github.com/dimunyx/Bibata-Modern-Catppuccin-Mocha-Blue/raw/refs/heads/main/pkgs/Bibata-Modern-Catppuccin-Mocha-Blue.tar.xz";
+      hash = "sha256-gNdBFXAaaeRKIgYM8Nwl8X+Wupa3CLHeJ49A35/Ams8=";
+    };
+
+    installPhase = ''
+      install -dm 0755 "$out/share/icons"
+      tar -xJf "$src" -C "$out/share/icons"
+    '';
+
+    meta = {
+      description = "Bibata Modern Catppuccin Mocha Blue cursor theme";
+      homepage = "https://github.com/dimunyx/Bibata-Modern-Catppuccin-Mocha-Blue";
+      license = lib.licenses.gpl3Only;
+      platforms = lib.platforms.linux;
+      maintainers = [ ];
+    };
+}
