From: "Ming-Chuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-libpinyin: fix build with opencc 1.4.0
Date: Tue, 18 Aug 2026 06:44:44 +0000
Message-ID: <553817.patch.fa6b177e1583@nixpkgs.nixlore.dev>
In-Reply-To: <553817@nixpkgs.nixlore.dev>
References: <553817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553817/commits/fa6b177e15839d044c13b3e1df2034e861e8a684
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-engines/ibus-libpinyin/default.nix            | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
index 6412d8731901..4c4e7b813dff 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-libpinyin/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   autoreconfHook,
   gettext,
   gobject-introspection,
@@ -32,6 +33,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-3QZHovjzGifWLFVudCnJOwMn/M3Nzfn8CZ1HpQwzUVw=";
   };
 
+  patches = [
+    # Drop -std=c++0x, fix build with opencc >= 1.4.0 header files, which require C++17
+    (fetchpatch2 {
+      name = "fix-build-with-opencc-1.4.patch";
+      url = "https://github.com/libpinyin/ibus-libpinyin/commit/42ad7d20b803c10ce6d8921ccff5c6282bb4818c.patch?full_index=1";
+      hash = "sha256-ndAJd+EEyluvjZL1gXM8HbfgEtwQETw0Lu1WAwcou4M=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     gettext
