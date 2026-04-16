From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.maplibre-native-qt: fix build with gcc15
Date: Thu, 16 Apr 2026 01:24:16 +0000
Message-ID: <508915.rc3090265127@nixpkgs.nixlore.dev>
In-Reply-To: <508915.patch.d28c93eaa5ff@nixpkgs.nixlore.dev>
References: <508915@nixpkgs.nixlore.dev> <508915.patch.d28c93eaa5ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508915#discussion_r3090265127
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/maplibre-native-qt/default.nix b/pkgs/development/libraries/maplibre-native-qt/default.nix
> @@ -18,6 +19,16 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # fix build with gcc15
> +    (fetchpatch {
> +      url = "https://github.com/maplibre/maplibre-native/commit/dde3fdd398a5f7b49300b1a761057bdd3286ae24.patch?full_index=1";

```suggestion
      url = "https://github.com/maplibre/maplibre-native/commit/dde3fdd398a5f7b49300b1a761057bdd3286ae24.patch";
```
no need for this unless you use `fetchpatch2`
