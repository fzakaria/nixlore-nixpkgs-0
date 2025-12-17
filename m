From: "heizu" <heizu@hell.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] google-sans-flex: init at 1.0
Date: Wed, 17 Dec 2025 15:37:00 +0000
Message-ID: <471699.patch.785e4df1e01d@nixpkgs.nixlore.dev>
In-Reply-To: <471699@nixpkgs.nixlore.dev>
References: <471699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471699/commits/785e4df1e01d7258ec05ea7ccfb7d1c8dbc90a7c
X-GitHub-Login: he1zu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-sans-flex/package.nix | 33 ++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/go/google-sans-flex/package.nix

diff --git a/pkgs/by-name/go/google-sans-flex/package.nix b/pkgs/by-name/go/google-sans-flex/package.nix
new file mode 100644
index 000000000000..2c3555c27cd4
--- /dev/null
+++ b/pkgs/by-name/go/google-sans-flex/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "google-sans-flex";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "he1zu";
+    repo = "google-sans-flex";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-r0OpOnxuYnC0ttYuzuFDobfpnkSb0dlFqvFrqKXdHTM=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Google Sans Flex variable font";
+    homepage = "https://fonts.google.com/specimen/Google+Sans+Flex";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ heizu ];
+    platforms = lib.platforms.all;
+  };
+})
