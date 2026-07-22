From: "Kentaro Wuertele" <ken@wuertele.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kanjivg: init at r20260714
Date: Wed, 22 Jul 2026 16:52:04 +0000
Message-ID: <544612.patch.3254cad473d7@nixpkgs.nixlore.dev>
In-Reply-To: <544612@nixpkgs.nixlore.dev>
References: <544612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544612/commits/3254cad473d7ac527cf79ef4a39d971116d3a00e
X-GitHub-Login: kentario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanjivg/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ka/kanjivg/package.nix

diff --git a/pkgs/by-name/ka/kanjivg/package.nix b/pkgs/by-name/ka/kanjivg/package.nix
new file mode 100644
index 000000000000..8f5162ea382c
--- /dev/null
+++ b/pkgs/by-name/ka/kanjivg/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "kanjivg";
+  version = "r20260714";
+  src = fetchFromGitHub {
+    owner = "KanjiVG";
+    repo = "kanjivg";
+    rev = "d95a97627fd9fe5b2c8d06ca81e38149609c0c1e";
+    hash = "sha256-gRQUu3PNFuGIhEAqNGiAcq50jZOdaHM7HQlhabubauk=";
+  };
+
+  buildPhase = ''
+    mkdir -p $out
+    cp kanji/* $out
+  '';
+
+  meta = {
+    description = "Stroke order diagrams for Japanese kanji";
+    homepage = "https://kanjivg.tagaini.net/";
+    license = lib.licenses.cc-by-sa-30;
+    maintainers = with lib.maintainers; [ kentario ];
+  };
+}
