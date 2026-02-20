From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.27.1 -> 0.28.0
Date: Fri, 20 Feb 2026 22:25:53 +0000
Message-ID: <492298.c3937444947@nixpkgs.nixlore.dev>
In-Reply-To: <492298@nixpkgs.nixlore.dev>
References: <492298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492298#issuecomment-3937444947
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With that spidermonkey patch applied, I could complete a game without crashes. I’ve done the following, but I guess there is a cleaner way to do this? Would it be preferred to use fetchpatch to get the patch from the 0 A.D. gitea rather than extracting it from the tarball?
```diff
diff --git a/pkgs/by-name/ze/zeroad-unwrapped/package.nix b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
index fe7f2d73c..a5dab8181 100644
--- a/pkgs/by-name/ze/zeroad-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
@@ -49,6 +49,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-J+IXdV73apIv5Y2/WT2W5Utu0jddI/VIw1YZqmvVpCo=";
   };
 
+  spidermonkey_patched = spidermonkey_128.overrideAttrs(old: rec {
+    postPatch = (old.postPatch or "") + ''
+      tar -xvf ${finalAttrs.src} 0ad-${finalAttrs.version}/libraries/source/spidermonkey/patches/FixExtraGCTracing.diff --strip-components=5
+      patch -p1 < FixExtraGCTracing.diff
+    '';
+  });
+
   nativeBuildInputs = [
     python3
     perl
@@ -56,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    spidermonkey_128
+    finalAttrs.spidermonkey_patched
     boost
     icu
     libxml2
```
