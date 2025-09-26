From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] frigate: pin onnxruntime protobuf version
Date: Fri, 26 Sep 2025 09:32:08 +0000
Message-ID: <446288.patch.91b03371ba4e@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/91b03371ba4eb43f57f851ec3bd29ec360d52b15
X-GitHub-Login: DannyDannyDanny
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
