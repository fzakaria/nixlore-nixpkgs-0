From: "unchidev" <sheighees1lo6ol8eipaxaiquod4miew+claude.ai@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chordsketch: init at 0.2.0
Date: Wed, 15 Apr 2026 10:56:46 +0000
Message-ID: <510263.patch.e86ff34ccf45@nixpkgs.nixlore.dev>
In-Reply-To: <510263@nixpkgs.nixlore.dev>
References: <510263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510263/commits/e86ff34ccf45bef03d7542561119b189b6c495ba
X-GitHub-Login: unchidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chordsketch/package.nix | 37 +++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ch/chordsketch/package.nix

diff --git a/pkgs/by-name/ch/chordsketch/package.nix b/pkgs/by-name/ch/chordsketch/package.nix
new file mode 100644
index 000000000000..141abde7e7bf
--- /dev/null
+++ b/pkgs/by-name/ch/chordsketch/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "chordsketch";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "koedame";
+    repo = "chordsketch";
+    tag = "v${version}";
+    hash = "sha256-8i5rDUVmE5MKqXtXY8bgumEHr8jVS6bk9XClZATwC6E=";
+  };
+
+  cargoHash = "sha256-52vnW3E7Fdl2aLOKh+w13Tmf0PaD6FdXqf+YyCV6Yec=";
+
+  cargoBuildFlags = [ "--package" "chordsketch" ];
+  cargoTestFlags = [ "--package" "chordsketch" ];
+
+  meta = {
+    description = "ChordPro file format renderer and CLI (text, HTML, PDF)";
+    homepage = "https://github.com/koedame/chordsketch";
+    changelog = "https://github.com/koedame/chordsketch/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "chordsketch";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+  };
+}
