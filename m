From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] sparrow: split nativeBuildInputs and buildInputs
Date: Sun, 01 Nov 2026 20:10:40 +0000
Message-ID: <581908.patch.e04da5328935@nixpkgs.nixlore.dev>
In-Reply-To: <581908@nixpkgs.nixlore.dev>
References: <581908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581908/commits/e04da532893538c3dcb149e5e4fb70082c76587e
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
