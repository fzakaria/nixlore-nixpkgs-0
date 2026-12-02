From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passes: unbreak on darwin
Date: Wed, 02 Dec 2026 16:58:13 +0000
Message-ID: <596709.patch.3bf1b9c47542@nixpkgs.nixlore.dev>
In-Reply-To: <596709@nixpkgs.nixlore.dev>
References: <596709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596709/commits/3bf1b9c475428249aaa757cc5dfdbf611098dfd8
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/pa/passes/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/passes/package.nix b/pkgs/by-name/pa/passes/package.nix
index 57e1486b88df..ef9b89b65141 100644
--- a/pkgs/by-name/pa/passes/package.nix
+++ b/pkgs/by-name/pa/passes/package.nix
@@ -35,6 +35,15 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "conf.set('PYTHON', python.find_installation('python3').full_path())" "conf.set('PYTHON', '${
         lib.getExe (python3.withPackages (pp: [ pp.pygobject3 ]))
       }')"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Python's locale module lacks bindtextdomain/textdomain/gettext on Darwin
+    substituteInPlace src/passes.in \
+      --replace-fail "import locale" "import gettext" \
+      --replace-fail "locale." "gettext."
+
+    substituteInPlace src/model/barcode_content_encoder.py.in \
+      --replace-fail "libbarcode-content-encoder.so" "libbarcode-content-encoder${stdenv.hostPlatform.extensions.sharedLibrary}"
   '';
 
   strictDeps = true;
@@ -63,6 +72,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin; # Crashes
   };
 })
