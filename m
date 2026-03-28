From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: 25 -> 27
Date: Sat, 28 Mar 2026 01:21:07 +0000
Message-ID: <503803.rc3003882871@nixpkgs.nixlore.dev>
In-Reply-To: <503803.rc3000413811@nixpkgs.nixlore.dev>
References: <503803@nixpkgs.nixlore.dev> <503803.rc3000413811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503803#discussion_r3003882871
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
> @@ -23,29 +24,48 @@
> [...]
> +    repo = "fmt";
> +    tag = "11.2.0";
> +    hash = "sha256-sAlU5L/olxQUYcv8euVYWTTB8TrVeQgXLHtXy8IMEnU=";
> +  };
> +  libfmt-meson-patch = fetchurl {
> +    url = "https://wrapdb.mesonbuild.com/v2/fmt_11.2.0-1/get_patch";
> +    hash = "sha256-ZFvxwzWiRgi0s08W7RC5I3u7ATFIhmj7hkVCAiOeCGw=";
> +  };

The following patch seems to work. It seems sort of odd to just include the source, but cuious if you think this is beneficial.

```diff
diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
index 7cf36f9d00..1e02705d6a 100644
--- a/pkgs/by-name/op/openvpn3/package.nix
+++ b/pkgs/by-name/op/openvpn3/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   asio_1_32_0,
   glib,
+  fmt_11,
   jsoncpp,
   libcap_ng,
   libnl,
@@ -29,12 +30,6 @@
 }:
 let
   # Derived from subprojects/fmt.wrap
-  libfmt = fetchFromGitHub {
-    owner = "fmtlib";
-    repo = "fmt";
-    tag = "11.2.0";
-    hash = "sha256-sAlU5L/olxQUYcv8euVYWTTB8TrVeQgXLHtXy8IMEnU=";
-  };
   libfmt-meson-patch = fetchurl {
     url = "https://wrapdb.mesonbuild.com/v2/fmt_11.2.0-1/get_patch";
     hash = "sha256-ZFvxwzWiRgi0s08W7RC5I3u7ATFIhmj7hkVCAiOeCGw=";
@@ -59,7 +54,7 @@ stdenv.mkDerivation rec {
   ];
 
   prePatch = ''
-    cp -r ${libfmt} subprojects/fmt-11.2.0
+    cp -r ${fmt_11.src} subprojects/fmt-11.2.0
     chmod +w -R subprojects/fmt-11.2.0 # Allow patches for subprojects to work
     tmp=$(mktemp -d)
     unzip ${libfmt-meson-patch} -d $tmp
```
