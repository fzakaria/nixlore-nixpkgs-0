From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.llvm: backport patches to support arm64e.x1 support in base llvm
Date: Sat, 26 Sep 2026 09:34:28 +0000
Message-ID: <567075.rc4110936935@nixpkgs.nixlore.dev>
In-Reply-To: <567075.patch.004334035041@nixpkgs.nixlore.dev>
References: <567075@nixpkgs.nixlore.dev> <567075.patch.004334035041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567075#discussion_r4110936935
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/llvm/default.nix b/pkgs/development/rocm-modules/llvm/default.nix

backport 8x combo?

```diff
diff --git a/pkgs/development/rocm-modules/llvm/default.nix b/pkgs/development/rocm-modules/llvm/default.nix
index 1ff69dea9692..03aaf42b546b 100644
--- a/pkgs/development/rocm-modules/llvm/default.nix
+++ b/pkgs/development/rocm-modules/llvm/default.nix
@@ -313,6 +313,30 @@ overrideLlvmPackagesRocm (s: {
         relative = "llvm";
         hash = "sha256-6Pj3pRESaho60YhXWwaQxEKteSuziZseeT4FbZqZANk=";
       })
+      (fetchpatch {
+        name = "wasm-add-wasm32-linux-muslwali-target.patch";
+        url = "https://github.com/llvm/llvm-project/commit/7e7c923b5890e62f4b5920c2f8a2e51f586a186c.patch";
+        relative = "llvm";
+        hash = "sha256-KbM7M4osxaaxkn5UN+csNm+aKvaWgJ0KQnKHHpI+Qxo=";
+      })
+      (fetchpatch {
+        name = "adt-allow-arbitrary-number-of-cases-in-stringswitch.patch";
+        url = "https://github.com/llvm/llvm-project/commit/8642762ac356f0b8432b78d7a32c1f5213e494b3.patch";
+        relative = "llvm";
+        hash = "sha256-aQBmMSJ+aunE7HLpfIizBH7Be1kmcN6nxUk2sV9d3Qo=";
+      })
+      (fetchpatch {
+        name = "adt-migrate-stringswitch-cases-to-new-overload.patch";
+        url = "https://github.com/llvm/llvm-project/commit/2ed7baafc3bf5b4321e3f77dfb1ce291e62bcadc.patch";
+        relative = "llvm";
+        hash = "sha256-cV9POhuJFCnjCdPL6Lym2cmKLeW/2k34N2rwauxU7MA=";
+      })
+      (fetchpatch {
+        name = "lfi-introduce-aarch64-lfi-target.patch";
+        url = "https://github.com/llvm/llvm-project/commit/2c05ae4b8f85927d55f862fdf61bea564e2ea944.patch";
+        relative = "llvm";
+        hash = "sha256-yxvmZg3BTlIrNeer90cYnF7yuRyraeVg1nbiaRVr+zc=";
+      })
     ]
     ++ old.patches
     ++ [
@@ -407,6 +431,24 @@ overrideLlvmPackagesRocm (s: {
             relative = "clang";
             hash = "sha256-73IDPGZWKX4vny3x5FJ3/NQw8XRad9UNwfYkvQdMB4s=";
           })
+          (fetchpatch {
+            name = "wasm-add-wasm32-linux-muslwali-target.patch";
+            url = "https://github.com/llvm/llvm-project/commit/7e7c923b5890e62f4b5920c2f8a2e51f586a186c.patch";
+            relative = "clang";
+            hash = "sha256-QGqil4rs9wFFa8J25ghWKTE8YG2+AbGG81dt5ReAw9k=";
+          })
+          (fetchpatch {
+            name = "adt-migrate-stringswitch-cases-to-new-overload.patch";
+            url = "https://github.com/llvm/llvm-project/commit/2ed7baafc3bf5b4321e3f77dfb1ce291e62bcadc.patch";
+            relative = "clang";
+            hash = "sha256-w9sS+pwawHqxGkTAWMinzF1r9ZyWMTmI119X/NdQoc8=";
+          })
+          (fetchpatch {
+            name = "lfi-introduce-aarch64-lfi-target.patch";
+            url = "https://github.com/llvm/llvm-project/commit/2c05ae4b8f85927d55f862fdf61bea564e2ea944.patch";
+            relative = "clang";
+            hash = "sha256-CcwqLvhDAJSr3dkRDqJKe3pVD2G+w5JMgtGkUx6pUPc=";
+          })
         ]
         ++ old.patches
         ++ [
@@ -509,6 +551,15 @@ overrideLlvmPackagesRocm (s: {
       isGNU = false;
     };
   compiler-rt-libc = s.prev.compiler-rt-libc.overrideAttrs (old: {
+    patches = [
+      (fetchpatch {
+        name = "lfi-introduce-aarch64-lfi-target.patch";
+        url = "https://github.com/llvm/llvm-project/commit/2c05ae4b8f85927d55f862fdf61bea564e2ea944.patch";
+        relative = "compiler-rt";
+        hash = "sha256-xgvVXG+IGa9qwv60ioER6N5nC7XPRPEDHVUrQ5n9RBI=";
+      })
+    ]
+    ++ old.patches;
     meta = old.meta // llvmMeta;
   });
   compiler-rt = s.final.compiler-rt-libc;
```
