From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] frigate: fix by overriding tokenizers
Date: Thu, 27 Aug 2026 09:53:17 +0000
Message-ID: <556990.patch.e25118aea46b@nixpkgs.nixlore.dev>
In-Reply-To: <556990@nixpkgs.nixlore.dev>
References: <556990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556990/commits/e25118aea46b47619569bd9cd377d1123dc4bb72
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frigate/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 162e3d86f630..e41e15179fd0 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -6,6 +6,7 @@
   callPackage,
   python313Packages,
   fetchFromGitHub,
+  rustPlatform,
   fetchurl,
   ffmpeg-headless,
   sqlite-vec,
@@ -41,6 +42,30 @@ let
         };
       });
 
+      # transformers 4.* is not compatible with the latest tokenizers
+      tokenizers = super.tokenizers.overridePythonAttrs (
+        oldAttrs:
+        let
+          version = "0.22.1";
+          src = fetchFromGitHub {
+            owner = "huggingface";
+            repo = "tokenizers";
+            tag = "v${version}";
+            hash = "sha256-1ijP16Fw/dRgNXXX9qEymXNaamZmlNFqbfZee82Qz6c=";
+          };
+          sourceRoot = "${src.name}/bindings/python";
+        in
+        {
+          inherit version src sourceRoot;
+
+          cargoDeps = rustPlatform.fetchCargoVendor {
+            inherit (oldAttrs) pname;
+            inherit version src sourceRoot;
+            hash = "sha256-CKbnFtwsEtJ11Wnn8JFpHd7lnUzQMTwJ1DmmB44qciM=";
+          };
+        }
+      );
+
       huggingface-hub = super.huggingface-hub_0;
       transformers = super.transformers_4;
     }
