From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: fix build
Date: Tue, 26 Aug 2025 07:57:00 +0000
Message-ID: <437041.patch.e6291061e533@nixpkgs.nixlore.dev>
In-Reply-To: <437041@nixpkgs.nixlore.dev>
References: <437041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437041/commits/e6291061e533ac4eaddd69df57a2ffecb5e47467
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/default.nix        |  1 +
 pkgs/games/anki/patches/i18n.patch | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/games/anki/patches/i18n.patch

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index a98966bf73cc..1bfe8600f0ea 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -93,6 +93,7 @@ python3.pkgs.buildPythonApplication rec {
     ./patches/disable-auto-update.patch
     ./patches/remove-the-gl-library-workaround.patch
     ./patches/skip-formatting-python-code.patch
+    ./patches/i18n.patch
     # Used in with-addons.nix
     ./patches/allow-setting-addons-folder.patch
   ];
diff --git a/pkgs/games/anki/patches/i18n.patch b/pkgs/games/anki/patches/i18n.patch
new file mode 100644
index 000000000000..574cd453a1df
--- /dev/null
+++ b/pkgs/games/anki/patches/i18n.patch
@@ -0,0 +1,24 @@
+diff --git a/rslib/i18n/src/generated.rs b/rslib/i18n/src/generated.rs
+index f3526f79f..f3fa71ce8 100644
+--- a/rslib/i18n/src/generated.rs
++++ b/rslib/i18n/src/generated.rs
+@@ -4,6 +4,5 @@
+ // Include auto-generated content
+ 
+ #![allow(clippy::all)]
+-#![allow(text_direction_codepoint_in_literal)]
+ 
+ include!(concat!(env!("OUT_DIR"), "/strings.rs"));
+diff --git a/rslib/i18n/src/lib.rs b/rslib/i18n/src/lib.rs
+index bfd6f5ba2..b47c5b208 100644
+--- a/rslib/i18n/src/lib.rs
++++ b/rslib/i18n/src/lib.rs
+@@ -1,6 +1,8 @@
+ // Copyright: Ankitects Pty Ltd and contributors
+ // License: GNU AGPL, version 3 or later; http://www.gnu.org/licenses/agpl.html
+ 
++#![allow(text_direction_codepoint_in_literal)]
++
+ mod generated;
+ 
+ use std::borrow::Cow;
