From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] amiri: add doc output
Date: Mon, 02 Mar 2026 05:54:35 +0000
Message-ID: <495715.patch.a30f38070ee6@nixpkgs.nixlore.dev>
In-Reply-To: <495715@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715/commits/a30f38070ee62799db43aef7a7a2725d2515e860
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amiri/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amiri/package.nix b/pkgs/by-name/am/amiri/package.nix
index 763a7ee5fb2f..2e42acdacdaa 100644
--- a/pkgs/by-name/am/amiri/package.nix
+++ b/pkgs/by-name/am/amiri/package.nix
@@ -14,13 +14,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-BsYPMBlRdzlkvyleZIxGDuGjmqhDlEJ4udj8zoKUSzA=";
   };
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   nativeBuildInputs = [ installFonts ];
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/doc/amiri-${finalAttrs.version}
-    mv {*.html,*.txt,*.md} $out/share/doc/amiri-${finalAttrs.version}/
+    mkdir -p $doc/share/doc/amiri-${finalAttrs.version}
+    mv {*.html,*.txt,*.md} $doc/share/doc/amiri-${finalAttrs.version}/
 
     runHook postInstall
   '';
