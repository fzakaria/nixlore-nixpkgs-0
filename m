From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers.writeCoshBin: support structured attributes
Date: Sun, 22 Nov 2026 22:00:18 +0000
Message-ID: <591876.patch.5124b7daffa7@nixpkgs.nixlore.dev>
In-Reply-To: <591876@nixpkgs.nixlore.dev>
References: <591876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591876/commits/5124b7daffa71582d66a5358ad080a202a0e5e91
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.2-sol)
---
 pkgs/build-support/writers/scripts.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 7e2811d8e0e9..770ff22359b1 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1547,16 +1547,9 @@ rec {
       bytecode =
         content:
         let
-          env =
-            if types.str.check content then
-              {
-                inherit content;
-                passAsFile = [ "content" ];
-              }
-            else
-              { contentPath = content; };
+          contentPath = if types.str.check content then pkgs.writeText "${name}.cosh" content else content;
         in
-        pkgs.runCommandLocal "${name}.chc" env /* bash */ ''
+        pkgs.runCommandLocal "${name}.chc" { inherit contentPath; } /* bash */ ''
           set -euf
           ${interpreter} -c -o "$out" "$contentPath"
           [ -f "$out" ]
