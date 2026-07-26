From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] minimal-bootstrap/bash2: store removed attribute names in higher scope
Date: Sun, 26 Jul 2026 21:16:15 +0000
Message-ID: <546067.patch.cc5d66da0465@nixpkgs.nixlore.dev>
In-Reply-To: <546067@nixpkgs.nixlore.dev>
References: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067/commits/cc5d66da04650130bd2c55f9e8e682c141a6dd15
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
index 2befec377569..c7ceced4416f 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
@@ -103,6 +103,7 @@ kaem.runCommand "${pname}-${version}"
           mescc-tools-extra
         ];
         defaultBinPath = lib.makeBinPath defaultBuildInputs;
+        removedAttributeNames = [ "nativeBuildInputs" ];
       in
       name: env: buildCommand:
       derivationWithMeta (
@@ -122,7 +123,7 @@ kaem.runCommand "${pname}-${version}"
             else
               lib.makeBinPath (env.nativeBuildInputs ++ defaultBuildInputs);
         }
-        // (removeAttrs env [ "nativeBuildInputs" ])
+        // (removeAttrs env removedAttributeNames)
       );
 
     passthru.tests.get-version =
