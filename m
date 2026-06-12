From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yt-dlp: split `man` & `doc` outputs
Date: Fri, 12 Jun 2026 22:37:49 +0000
Message-ID: <531172.patch.80dfb7cc82c9@nixpkgs.nixlore.dev>
In-Reply-To: <531172@nixpkgs.nixlore.dev>
References: <531172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531172/commits/80dfb7cc82c903d460ca189cc3028faae886564a
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output size changes:
- out: 27724K -> 26768K
- doc: 0K -> 908K
- man: 0K -> 48K
---
 pkgs/by-name/yt/yt-dlp/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index d02d3c968c27..c5022c94606e 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -54,6 +54,12 @@ python3Packages.buildPythonApplication rec {
     ''}
   '';
 
+  outputs = [
+    "out"
+    "man"
+    "doc"
+  ];
+
   build-system = with python3Packages; [ hatchling ];
 
   nativeBuildInputs = [
@@ -137,7 +143,7 @@ python3Packages.buildPythonApplication rec {
       --fish completions/fish/yt-dlp.fish \
       --zsh completions/zsh/_yt-dlp
 
-    install -Dm644 Changelog.md README.md -t "$out/share/doc/yt_dlp"
+    install -Dm644 Changelog.md README.md -t "$doc/share/doc/yt_dlp"
   ''
   + lib.optionalString withAlias ''
     ln -s "$out/bin/yt-dlp" "$out/bin/youtube-dl"
