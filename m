From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] minimal-bootstrap/writeTextFile: only create PATH once
Date: Sun, 26 Jul 2026 21:16:06 +0000
Message-ID: <546067.patch.0840b8d65199@nixpkgs.nixlore.dev>
In-Reply-To: <546067@nixpkgs.nixlore.dev>
References: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067/commits/0840b8d6519993413598c5e4c2a98a6dd45ddd09
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/utils.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
index bb7959504a59..e49e33abf00f 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
@@ -58,6 +58,9 @@ rec {
     ) baseDrv;
 
   writeTextFile =
+    let
+      PATH = lib.makeBinPath [ mescc-tools-extra ];
+    in
     {
       name, # the name of the derivation
       text,
@@ -89,7 +92,7 @@ rec {
         ))
       ];
 
-      PATH = lib.makeBinPath [ mescc-tools-extra ];
+      inherit PATH;
       destinationDir = dirOf destination;
       inherit destination;
     };
