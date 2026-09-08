From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] sparrow: split nativeBuildInputs and buildInputs
Date: Tue, 08 Sep 2026 02:20:20 +0000
Message-ID: <561128.patch.a68340683f78@nixpkgs.nixlore.dev>
In-Reply-To: <561128@nixpkgs.nixlore.dev>
References: <561128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561128/commits/a68340683f787fd6ffa1571271f16c6adb3bd4d5
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix the cross compilation

(cherry picked from commit 6dcc1c965cd172d2af747864e647bf3dc6380995)
---
 pkgs/by-name/sp/sparrow/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
index 338690333319..e284225aea2f 100644
--- a/pkgs/by-name/sp/sparrow/package.nix
+++ b/pkgs/by-name/sp/sparrow/package.nix
@@ -180,6 +180,9 @@ let
       gnugrep
       openjdk
       autoPatchelfHook
+    ];
+
+    buildInputs = [
       (lib.getLib stdenv.cc.cc)
       zlib
       libusb1
