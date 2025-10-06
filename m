From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kmein@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stag-id3: init at 1.0
Date: Mon, 06 Oct 2025 11:32:00 +0000
Message-ID: <449102.patch.a6568482d61c@nixpkgs.nixlore.dev>
In-Reply-To: <449102@nixpkgs.nixlore.dev>
References: <449102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449102/commits/a6568482d61cea34f04ad1161fe188024d04059e
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stag-id3/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/st/stag-id3/package.nix

diff --git a/pkgs/by-name/st/stag-id3/package.nix b/pkgs/by-name/st/stag-id3/package.nix
new file mode 100644
index 000000000000..aefaba5a91a2
--- /dev/null
+++ b/pkgs/by-name/st/stag-id3/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+  taglib,
+  zlib,
+  installShellFiles,
+}:
+stdenv.mkDerivation rec {
+  pname = "stag";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "smabie";
+    repo = "stag";
+    tag = "v${version}";
+    hash = "sha256-IWb6ZbPlFfEvZogPh8nMqXatrg206BTV2DYg7BMm7R4=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+  buildInputs = [
+    ncurses
+    taglib
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D stag $out/bin/stag-id3
+    installManPage stag.1
+    runHook postInstall
+  '';
+  meta = {
+    mainProgram = "stag-id3";
+    description = "public domain utf8 curses based audio file tagger";
+    homepage = "https://github.com/smabie/stag";
+    license = lib.licenses.publicDomain;
+    maintainers = [ lib.maintainers.kmein ];
+    platforms = lib.platforms.unix;
+  };
+}
