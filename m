From: "Victor" <lostfreeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tt-rss-plugin-markasread: init at 2022-07-05
Date: Mon, 14 Jul 2025 19:34:40 +0000
Message-ID: <425189.patch.898c10f72cb9@nixpkgs.nixlore.dev>
In-Reply-To: <425189@nixpkgs.nixlore.dev>
References: <425189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425189/commits/898c10f72cb9eb899c0af09e8ad4c7ba1277e1a7
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tt/tt-rss-plugin-markasread/package.nix   | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix

diff --git a/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix b/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix
new file mode 100644
index 000000000000..a26e4406564b
--- /dev/null
+++ b/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  tt-rss,
+}:
+
+stdenv.mkDerivation {
+  pname = "tt-rss-plugin-markasread";
+  version = "unstable-2022-07-05";
+
+  src = fetchFromGitHub {
+    owner = "Elv1zz";
+    repo = "ttrss_plugin-markasread";
+    rev = "7aa64334689869320ff9635e05221705b4ad136b";
+    sha256 = "sha256-IDCwlxWIchfIq4KmpCF6plFuM+BNQtDS0s8fkwwNqCQ=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/markasread
+
+    cp init.php markasread.css markasread.js *.png $out/markasread/
+  '';
+
+  meta = with lib; {
+    description = "Google Reader like 'Mark as read' checkbox for Tiny Tiny RSS";
+    longDescription = ''
+      This plugin for Tiny Tiny RSS (tt-rss) adds a checkbox in the article
+      footer to mark an article as read and unread just like in discontinued
+      Google Reader.
+    '';
+    license = licenses.free; # No explicit license found in repository
+    homepage = "https://github.com/Elv1zz/ttrss_plugin-markasread";
+    maintainers = with maintainers; [ lostmsu ];
+    inherit (tt-rss.meta) platforms;
+  };
+}
