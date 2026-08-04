From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] sparrow: split nativeBuildInputs and buildInputs
Date: Tue, 04 Aug 2026 08:50:35 +0000
Message-ID: <549066.patch.6dcc1c965cd1@nixpkgs.nixlore.dev>
In-Reply-To: <549066@nixpkgs.nixlore.dev>
References: <549066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549066/commits/6dcc1c965cd172d2af747864e647bf3dc6380995
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix the cross compilation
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
