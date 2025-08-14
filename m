From: "ritascarlet" <sashasafonov080@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arashi: init at 25.08.3
Date: Thu, 14 Aug 2025 20:34:04 +0000
Message-ID: <433774.patch.4bfe6c41f100@nixpkgs.nixlore.dev>
In-Reply-To: <433774@nixpkgs.nixlore.dev>
References: <433774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433774/commits/4bfe6c41f1005eee6ef61e0fdab2b88a58142910
X-GitHub-Login: alexrosette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arashi/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ar/arashi/package.nix

diff --git a/pkgs/by-name/ar/arashi/package.nix b/pkgs/by-name/ar/arashi/package.nix
new file mode 100644
index 000000000000..2b0cb388db49
--- /dev/null
+++ b/pkgs/by-name/ar/arashi/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "arashi";
+  version = "25.08.3";
+
+  src = fetchFromGitHub {
+    owner = "0hStormy";
+    repo = "Arashi";
+    tag = finalAttrs.version;
+    hash = "sha256-wmYsAfgdwn6ZLF70avNmjoU5VZNBZdV7dPSe8ycNdHE=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons/Arashi
+    cp -r . $out/share/icons/Arashi/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Arashi icon theme";
+    homepage = "https://github.com/0hStormy/Arashi";
+    license = lib.licenses.cc-by-sa-40;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ritascarlet ];
+  };
+})
