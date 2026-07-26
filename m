From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] minimal-bootstrap/bash: store removed attribute names in higher scope
Date: Sun, 26 Jul 2026 21:16:14 +0000
Message-ID: <546067.patch.22391aa3c955@nixpkgs.nixlore.dev>
In-Reply-To: <546067@nixpkgs.nixlore.dev>
References: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067/commits/22391aa3c955de3294de9341665c42dd71ee8ea2
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/minimal-bootstrap/bash/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
index a4a6cb56b458..9e7a2ceebd20 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
@@ -56,6 +56,10 @@ bootBash.runCommand "${pname}-${version}"
           coreutils
         ];
         defaultBinPath = lib.makeBinPath defaultBuildInputs;
+        removedAttributeNames = [
+          "nativeBuildInputs"
+          "passthru"
+        ];
       in
       name: env: buildCommand:
       derivationWithMeta (
@@ -92,10 +96,7 @@ bootBash.runCommand "${pname}-${version}"
             isFromMinBootstrap = true;
           };
         }
-        // (removeAttrs env [
-          "nativeBuildInputs"
-          "passthru"
-        ])
+        // (removeAttrs env removedAttributeNames)
       );
     passthru.tests.get-version =
       result:
