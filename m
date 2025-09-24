From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: frigate
Date: Wed, 24 Sep 2025 04:50:16 +0000
Message-ID: <444636.c3326492608@nixpkgs.nixlore.dev>
In-Reply-To: <444636@nixpkgs.nixlore.dev>
References: <444636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444636#issuecomment-3326492608
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can use this to remedy in the mean time:

```patch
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
```
