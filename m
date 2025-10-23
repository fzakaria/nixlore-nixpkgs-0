From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 11.0.0 -> 13.0.0
Date: Thu, 23 Oct 2025 15:23:56 +0000
Message-ID: <454590.rc2455600115@nixpkgs.nixlore.dev>
In-Reply-To: <454590.patch.6784ffd6051c@nixpkgs.nixlore.dev>
References: <454590@nixpkgs.nixlore.dev> <454590.patch.6784ffd6051c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454590#discussion_r2455600115
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/copyq/default.nix b/pkgs/applications/misc/copyq/default.nix
> @@ -48,6 +48,7 @@ stdenv.mkDerivation rec {
>      kdePackages.kconfig
>      kdePackages.kstatusnotifieritem
>      kdePackages.knotifications
> +    kdePackages.kguiaddons
>    ];

https://github.com/hluk/CopyQ/pull/3268 fixes the Qt 6.10 build failure 

```diff
diff --git a/pkgs/applications/misc/copyq/default.nix b/pkgs/applications/misc/copyq/default.nix
index 130c8bbb1c7c..d38170dc998c 100644
--- a/pkgs/applications/misc/copyq/default.nix
+++ b/pkgs/applications/misc/copyq/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   ninja,
   qtbase,
@@ -28,6 +29,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-wxjUL5mGXAMNVGP+dAh1NrE9tw71cJW9zmLsaCVphTo=";
   };
 
+  patches = [
+    # https://github.com/hluk/CopyQ/pull/3268
+    (fetchpatch2 {
+      url = "https://github.com/hluk/CopyQ/commit/103903593c37c9db5406d276e0097fbf18d2a8c4.patch?full_index=1";
+      hash = "sha256-zywE6ntMw+WvTyilXwvd4lfQRAAB9R/AGpwtwwPFZZE=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
```
