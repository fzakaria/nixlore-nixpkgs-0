From: "Gabriel Santos" <gabrielsantosdesouza@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alcarin-tengwar: init at 0.83
Date: Sun, 15 Mar 2026 23:17:59 +0000
Message-ID: <500240.patch.7082a72f59ba@nixpkgs.nixlore.dev>
In-Reply-To: <500240@nixpkgs.nixlore.dev>
References: <500240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500240/commits/7082a72f59ba963832e8b2b070c12c485c537c15
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alcarin-tengwar/package.nix | 28 +++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/al/alcarin-tengwar/package.nix

diff --git a/pkgs/by-name/al/alcarin-tengwar/package.nix b/pkgs/by-name/al/alcarin-tengwar/package.nix
new file mode 100644
index 000000000000..d792aaf678a4
--- /dev/null
+++ b/pkgs/by-name/al/alcarin-tengwar/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "alcarin-tengwar";
+  version = "0.83";
+
+  src = fetchFromGitHub {
+    owner = "Tosche";
+    repo = "Alcarin-Tengwar";
+    rev = "a4530d430ea01871b0b0a54d1de218d2ffde0ea5";
+    hash = "sha256-W1PJ2ABjtGUhWp6XBUq6Zox7uG81tMEs13GidfwgD6Q=";
+  };
+
+  nativeBuildInputs = [ installFonts ];
+
+  meta = {
+    description = "Typeface designed to provide Tengwar symbols";
+    homepage = "https://github.com/Tosche/Alcarin-Tengwar";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ gs-101 ];
+    platforms = lib.platforms.all;
+  };
+})
