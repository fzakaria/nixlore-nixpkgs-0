From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] virtualbox: 7.1.12 -> 7.1.14
Date: Mon, 03 Nov 2025 07:48:37 +0000
Message-ID: <457767.c3479287956@nixpkgs.nixlore.dev>
In-Reply-To: <457767@nixpkgs.nixlore.dev>
References: <457767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457767#issuecomment-3479287956
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix virtualboxKvm:

```diff
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index ef41e89580f6..1b3f1abab763 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -76,8 +76,8 @@ let
   virtualboxSubVersion = "";
   virtualboxSha256 = "6a4eea884cd98049a5357133b718078d8aaae68047836a3f86cd5904336d6218";
 
-  kvmPatchVersion = "20250207";
-  kvmPatchHash = "sha256-GzRLIXhzWL1NLvaGKcWVBCdvay1IxgJUE4koLX1ze7Y=";
+  kvmPatchVersion = "20251103-7.1";
+  kvmPatchHash = "sha256-5OyC8ZTQPH6SmkAYfplpLNDPvkLt7/ViI6pFpf4/CK0=";
 
   # The KVM build is not compatible to VirtualBox's kernel modules. So don't export
   # modsrc at all.
@@ -431,7 +431,5 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "VirtualBox";
-    # virtualboxKvm patch does not apply correctly anymore
-    broken = enableKvm;
   };
 })
```
