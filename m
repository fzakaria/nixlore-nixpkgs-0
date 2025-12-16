From: "Sinjin2300" <root@sinjin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] bincryter: init at v1.3
Date: Tue, 16 Dec 2025 02:20:59 +0000
Message-ID: <471222.patch.343451eb95d6@nixpkgs.nixlore.dev>
In-Reply-To: <471222@nixpkgs.nixlore.dev>
References: <471222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471222/commits/343451eb95d6c255f9a038abd99b2770f08f2c15
X-GitHub-Login: Sinjin2300
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bincrypter/package.nix | 47 ++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/bi/bincrypter/package.nix

diff --git a/pkgs/by-name/bi/bincrypter/package.nix b/pkgs/by-name/bi/bincrypter/package.nix
new file mode 100644
index 000000000000..c5eae64d1c57
--- /dev/null
+++ b/pkgs/by-name/bi/bincrypter/package.nix
@@ -0,0 +1,47 @@
+{
+  pkgs,
+  lib,
+  fetchFromGitHub,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  pname = "bincrypter";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "hackerschoice";
+    repo = "bincrypter";
+    rev = "master";
+    sha256 = "sha256-5xymjIHgYm0d3vpdNVpagq0tnUV2HlLV2DdcCXSso+Y=";
+  };
+
+  buildInputs = with pkgs; [
+    perl
+    openssl
+  ];
+
+  nativeBuildInputs = with pkgs; [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+
+    cp bincrypter.sh $out/bin/bincrypter
+
+    wrapProgram $out/bin/bincrypter \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          pkgs.perl
+          pkgs.openssl
+        ]
+      }
+  '';
+  meta = {
+    description = "Pack/Encrypt/Obfuscate ELF + SHELL scripts";
+    homepage = "https://github.com/hackerschoice/bincrypter";
+    license = lib.licenses.gpl2Plus;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ sinjin2300 ];
+    mainProgram = "bincrypter";
+  };
+}
