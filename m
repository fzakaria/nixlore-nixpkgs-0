From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] minimal-bootstrap/kaem: move removed attribute names to higher scope
Date: Sun, 26 Jul 2026 21:16:09 +0000
Message-ID: <546067.patch.fbfa8e559d24@nixpkgs.nixlore.dev>
In-Reply-To: <546067@nixpkgs.nixlore.dev>
References: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067/commits/fbfa8e559d24db631e32f175298dfc347d2f0d06
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/stage0-posix/kaem/default.nix      | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
index 5ad971d63553..aa29e272c1a0 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
@@ -36,6 +36,7 @@ derivationWithMeta {
         mescc-tools-extra
       ];
       defaultBinPath = lib.makeBinPath defaultBuildInputs;
+      removedAttributeNames = [ "nativeBuildInputs" ];
     in
     name: env: buildCommand:
     derivationWithMeta (
@@ -56,7 +57,7 @@ derivationWithMeta {
           else
             lib.makeBinPath (env.nativeBuildInputs ++ defaultBuildInputs);
       }
-      // (removeAttrs env [ "nativeBuildInputs" ])
+      // (removeAttrs env removedAttributeNames)
     );
 
   meta = {
