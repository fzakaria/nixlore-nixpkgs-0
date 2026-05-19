From: "cedric-star" <cdrc.wnsch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ap-visual-sorting: init at 1.0.0
Date: Tue, 19 May 2026 15:05:33 +0000
Message-ID: <521973.patch.b9423ddd625e@nixpkgs.nixlore.dev>
In-Reply-To: <521973@nixpkgs.nixlore.dev>
References: <521973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521973/commits/b9423ddd625e2e7c695a2c92c4578a533eeafa01
X-GitHub-Login: cedric-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/ap-visual-sorting/package.nix | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ap/ap-visual-sorting/package.nix

diff --git a/pkgs/by-name/ap/ap-visual-sorting/package.nix b/pkgs/by-name/ap/ap-visual-sorting/package.nix
new file mode 100644
index 000000000000..353f8c376bb9
--- /dev/null
+++ b/pkgs/by-name/ap/ap-visual-sorting/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  raylib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ap-visual-sorting";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "cedric-star";
+    repo = "ap-visual-sorting";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-SPUfhQD4i04W3Om/qhcDGSs0/0qzv5EyijU43EovyZo="; # placeholder
+  };
+
+  buildInputs = [ raylib ];
+
+  # Falls dein Makefile kein PREFIX/DESTDIR unterstützt:
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp MySorter $out/bin/ap-visual-sorting
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Visualize sorting algorithms written in C";
+    homepage = "https://github.com/cedric-star/ap-visual-sorting";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ]; # deinen GitHub-Namen hier, nach PR
+    mainProgram = "ap-visual-sorting";
+    platforms = lib.platforms.linux; # raylib hat Einschränkungen
+  };
+})
\ No newline at end of file
