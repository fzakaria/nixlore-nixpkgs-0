From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-{mac,qt,qt5}: enable mac gui
Date: Tue, 07 Apr 2026 11:52:37 +0000
Message-ID: <500850.c4198746354@nixpkgs.nixlore.dev>
In-Reply-To: <500850@nixpkgs.nixlore.dev>
References: <500850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500850#issuecomment-4198746354
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is that https://github.com/transmission/transmission/blob/7dc14d2fd4ed5d26f06bd7ed0dfd57aba7428926/qt/NativeIconMac.mm uses symbols from AppKit and CoreGraphics (transitively), but upstream's https://github.com/transmission/transmission/blob/7dc14d2fd4ed5d26f06bd7ed0dfd57aba7428926/qt/CMakeLists.txt doesn't link those frameworks explicitly

I'm _guessing_ they rely on clang's module auto-linking, which doesn't kick in for our build. I was able to build (`transmission_4-qt` and `transmission_4-mac` (even with `sandbox = relaxed`)) by substituting `"-framework AppKit" "-framework CoreGraphics"` next to `transmission::qt_impl` in qt's CMakeLists.txt:

```diff
diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index 3e991199f3..17c9833112 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -125,6 +125,12 @@
     # Upstream uses different config file name.
     substituteInPlace CMakeLists.txt \
       --replace-fail 'find_package(UtfCpp)' 'find_package(utf8cpp)'
+  ''
+  + optionalString (stdenv.hostPlatform.isDarwin && (enableQt5 || enableQt6)) ''
+    substituteInPlace qt/CMakeLists.txt \
+      --replace-fail \
+        'transmission::qt_impl)' \
+        'transmission::qt_impl "-framework AppKit" "-framework CoreGraphics")'
   '';
 
   nativeBuildInputs = [
```
