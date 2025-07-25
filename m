From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] nixVersions.nix_2_3.passthru.aws-sdk-cpp: Mark broken
Date: Fri, 25 Jul 2025 18:04:41 +0000
Message-ID: <428410.patch.12db043825cb@nixpkgs.nixlore.dev>
In-Reply-To: <428410@nixpkgs.nixlore.dev>
References: <428410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428410/commits/12db043825cb2574093f8240b859a33ee1f0d143
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/dependencies.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/package-management/nix/dependencies.nix b/pkgs/tools/package-management/nix/dependencies.nix
index 281b1f6c390c..cf3312d74779 100644
--- a/pkgs/tools/package-management/nix/dependencies.nix
+++ b/pkgs/tools/package-management/nix/dependencies.nix
@@ -66,6 +66,13 @@ regular@{
 
           # only a stripped down version is build which takes a lot less resources to build
           requiredSystemFeatures = [ ];
+          meta = args.meta // {
+            description = "C++ interface for Amazon Web Services (Old version)";
+            # The aws packages got updated and are no longer compatible with this old version.
+            # If someone wants to fix it then start with the patch here
+            # https://github.com/NixOS/nixpkgs/pull/428410#issuecomment-3121681782
+            broken = true;
+          };
         });
 
     aws-sdk-cpp =
