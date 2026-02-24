From: "Lila Hummel" <lilahummel@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] red-trul: init at 2.3.13
Date: Tue, 24 Feb 2026 20:51:06 +0000
Message-ID: <493782.patch.a7f4610afa83@nixpkgs.nixlore.dev>
In-Reply-To: <493782@nixpkgs.nixlore.dev>
References: <493782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493782/commits/a7f4610afa83c84f9c6439709717876128d27f33
X-GitHub-Login: LilaHummel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/red-trul/package.nix | 47 ++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/re/red-trul/package.nix

diff --git a/pkgs/by-name/re/red-trul/package.nix b/pkgs/by-name/re/red-trul/package.nix
new file mode 100644
index 000000000000..8be0dcdf670d
--- /dev/null
+++ b/pkgs/by-name/re/red-trul/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  flac2mp3,
+  ffmpeg,
+  sox,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "red-trul";
+  version = "2.3.13";
+
+  src = fetchFromGitHub {
+    owner = "lfence";
+    repo = "red-trul";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t8P59diMwYKaGuPuNajWDmRU0fBNT6yRwMBLIRfUhTk";
+  };
+
+  npmDepsHash = "sha256-BYgNgV0hTkfDByi/86X7ZLcAYKveVDiSKnvUfdjyfHc=";
+  dontNpmBuild = true;
+
+  postPatch = ''
+    substituteInPlace config.js \
+      --replace-fail '|| `''${__dirname}/flac2mp3/flac2mp3.pl`' '|| "${lib.getExe flac2mp3}"'
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/red-trul \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          ffmpeg
+          sox
+        ]
+      }"
+  '';
+
+  meta = {
+    mainProgram = "red-trul";
+    description = "Lightweight utility to transcode FLAC releases";
+    homepage = "https://github.com/lfence/red-trul";
+    changelog = "https://github.com/lfence/red-trul/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [ isc ];
+    maintainers = with lib.maintainers; [ lilahummel ];
+  };
+})
