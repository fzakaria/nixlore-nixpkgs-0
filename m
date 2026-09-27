From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssuika: init at 0-unstable-2026-06-30
Date: Sun, 27 Sep 2026 21:13:29 +0000
Message-ID: <567647.patch.88374e2547be@nixpkgs.nixlore.dev>
In-Reply-To: <567647@nixpkgs.nixlore.dev>
References: <567647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567647/commits/88374e2547becc1b1682ef2fe9247928348fe093
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssuika/package.nix | 53 ++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ss/ssuika/package.nix

diff --git a/pkgs/by-name/ss/ssuika/package.nix b/pkgs/by-name/ss/ssuika/package.nix
new file mode 100644
index 000000000000..a8d5d8892849
--- /dev/null
+++ b/pkgs/by-name/ss/ssuika/package.nix
@@ -0,0 +1,53 @@
+{
+  fetchFromCodeberg,
+  pkg-config,
+  raylib,
+  clangStdenv,
+  lib,
+}:
+clangStdenv.mkDerivation {
+  pname = "ssuika";
+  version = "0-unstable-2026-06-30";
+
+  src = fetchFromCodeberg {
+    owner = "nzuum";
+    repo = "ssuika";
+    rev = "8c942c0e9ced3ae6a912e8805e909fdc3a5c2670";
+    hash = "sha256-8nUyoAeISjAhmAH0M3MKuoCKMy6tMVL5Q/DOa0WnZkQ=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [ raylib ];
+
+  postPatch = ''
+    for f in src/sound.c src/grid.c;
+    do
+      substituteInPlace $f --replace-fail "assets/" "$out/share/ssuika/assets/"
+    done
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out $out/{bin,share/ssuika}
+    cp -r bin/ssuika $out/bin
+    cp -r assets $out/share/ssuika
+
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    mainProgram = "ssuika";
+    description = "Free Suika game alternative";
+    homepage = "https://codeberg.org/nzuum/ssuika";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ theobori ];
+    platforms = lib.platforms.unix;
+  };
+}
