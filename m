From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] minimal-bootstrap/kaem: only call makeBinPath if necessary
Date: Sun, 26 Jul 2026 21:16:08 +0000
Message-ID: <546067.patch.87a61ce0c6df@nixpkgs.nixlore.dev>
In-Reply-To: <546067@nixpkgs.nixlore.dev>
References: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067/commits/87a61ce0c6df457ffc493d8aa08130b706feca58
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/stage0-posix/kaem/default.nix  | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
index d3d5fdee98a7..5ad971d63553 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
@@ -35,6 +35,7 @@ derivationWithMeta {
         mescc-tools
         mescc-tools-extra
       ];
+      defaultBinPath = lib.makeBinPath defaultBuildInputs;
     in
     name: env: buildCommand:
     derivationWithMeta (
@@ -49,7 +50,11 @@ derivationWithMeta {
           (writeText "${name}-builder" buildCommand)
         ];
 
-        PATH = lib.makeBinPath ((env.nativeBuildInputs or [ ]) ++ defaultBuildInputs);
+        PATH =
+          if !env ? nativeBuildInputs then
+            defaultBinPath
+          else
+            lib.makeBinPath (env.nativeBuildInputs ++ defaultBuildInputs);
       }
       // (removeAttrs env [ "nativeBuildInputs" ])
     );
