From: "Lila Hummel" <lilahummel@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flac2mp3: init at 1.0.1
Date: Tue, 24 Feb 2026 20:51:05 +0000
Message-ID: <493782.patch.41402923e184@nixpkgs.nixlore.dev>
In-Reply-To: <493782@nixpkgs.nixlore.dev>
References: <493782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493782/commits/41402923e1846d77a750e738d658c7efd9df9b3f
X-GitHub-Login: LilaHummel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flac2mp3/package.nix | 65 ++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/fl/flac2mp3/package.nix

diff --git a/pkgs/by-name/fl/flac2mp3/package.nix b/pkgs/by-name/fl/flac2mp3/package.nix
new file mode 100644
index 000000000000..d387bff7e852
--- /dev/null
+++ b/pkgs/by-name/fl/flac2mp3/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  makeWrapper,
+  perl,
+  perlPackages,
+  flac,
+  lame,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "flac2mp3";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "robinbowes";
+    repo = "flac2mp3";
+    tag = version;
+    hash = "sha256-mzZAlCMQYcKEkeJ0464zE1+F5KwA9IjvAbx6aZVCaxI=";
+  };
+
+  patches = [
+    (fetchpatch {
+      # Fix https://github.com/robinbowes/flac2mp3/issues/58
+      url = "https://github.com/lfence/flac2mp3/commit/cf89d4abe09595299fcced61a42ed423a0186c20.patch";
+      hash = "sha256-XKNF1uxzHL0xGeMeVHro8r4EImf1VSTTt7rH4T4zodc=";
+    })
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ perl ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp -r lib/* $out/lib/
+    install -Dm755 flac2mp3.pl $out/bin/flac2mp3
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/flac2mp3 \
+      --prefix PERL5LIB : "$out/lib" \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          flac
+          lame
+        ]
+      }"
+  '';
+
+  meta = with lib; {
+    mainProgram = "flac2mp3";
+    description = "Tool to convert audio files from flac to mp3 format including the copying of tags";
+    homepage = "https://github.com/robinbowes/flac2mp3";
+    changelog = "https://github.com/robinbowes/flac2mp3/releases/tag/${src.tag}";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ lilahummel ];
+  };
+}
