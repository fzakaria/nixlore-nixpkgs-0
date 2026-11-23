From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-aitum-stream-suite: init at 1.2.6
Date: Mon, 23 Nov 2026 13:30:52 +0000
Message-ID: <591999.rc4666482119@nixpkgs.nixlore.dev>
In-Reply-To: <591999.patch.c53461de661f@nixpkgs.nixlore.dev>
References: <591999@nixpkgs.nixlore.dev> <591999.patch.c53461de661f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591999#discussion_r4666482119
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-stream-suite/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-aitum-stream-suite/package.nix
> @@ -27,26 +31,28 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  dontWrapQtApps = true;
> +
>    cmakeFlags = [
> -    "-DBUILD_OUT_OF_TREE=On"
> -    ''-DCMAKE_CXX_FLAGS="-Wno-error=deprecated-declarations"''
> +    "-DBUILD_OUT_OF_TREE=ON"

```suggestion
    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
```
