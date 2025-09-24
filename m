From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: pin onnxruntime protobuf version
Date: Wed, 24 Sep 2025 17:30:53 +0000
Message-ID: <445844.patch.0992415cdb2e@nixpkgs.nixlore.dev>
In-Reply-To: <445844@nixpkgs.nixlore.dev>
References: <445844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445844/commits/0992415cdb2e68564793a4c0f73badc9d61888ec
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for alignment with the tensorflow protobuf version, else
this crashes the interpreter.
---
 pkgs/by-name/fr/frigate/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 45429fbba313..1fea83763ece 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -10,6 +10,7 @@
   frigate,
   nixosTests,
   fetchpatch,
+  protobuf_21,
 }:
 
 let
@@ -38,6 +39,11 @@ let
           hash = "sha256-95xtUzzIxxvDtpHX/5uCHnTQTB8Fc08DZGUOR/SdKLs=";
         };
       });
+      onnxruntime = super.onnxruntime.override (old: {
+        onnxruntime = old.onnxruntime.override (old: {
+          protobuf = protobuf_21;
+        });
+      });
     };
   };
   python3Packages = python.pkgs;
