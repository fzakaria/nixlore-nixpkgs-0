From: "cubewhy" <qby140326@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fcitx5-ori: init at v0.1
Date: Sat, 03 Oct 2026 02:21:43 +0000
Message-ID: <569644.patch.3018633ed665@nixpkgs.nixlore.dev>
In-Reply-To: <569644@nixpkgs.nixlore.dev>
References: <569644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569644/commits/3018633ed6658d5e11a3173a97a7eab2a37e0e44
X-GitHub-Login: cubewhy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-ori/package.nix | 36 ++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-ori/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-ori/package.nix b/pkgs/by-name/fc/fcitx5-ori/package.nix
new file mode 100644
index 000000000000..1236e149bdbe
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-ori/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fcitx5-ori";
+  version = "0.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Reverier-Xu";
+    repo = "Ori-fcitx5";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wspAM/LM7v4VWWhD+Jf+IyAziUoPEXk84X2ZqxGiSoI=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fcitx5/themes
+    cp -r OriDark OriLight $out/share/fcitx5/themes
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Theme with round corners for fcitx5";
+    homepage = "https://github.com/Reverier-Xu/Ori-fcitx5";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ cubewhy ];
+  };
+})
