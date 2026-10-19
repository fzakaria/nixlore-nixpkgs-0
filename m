From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Mon, 19 Oct 2026 14:44:36 +0000
Message-ID: <556193.rc4315198155@nixpkgs.nixlore.dev>
In-Reply-To: <556193.patch.4e72110cb6da@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev> <556193.patch.4e72110cb6da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4315198155
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/me/metal-toolchain/package.nix b/pkgs/os-specific/darwin/by-name/me/metal-toolchain/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    ipsw
> +    _7zz
> +  ];
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +
> +    ipsw ota extract --key-val '${decryptionKey}' --output . --pattern 'AssetData/Restore/.*\.dmg$' --confirm "$src"

Allow for pinning via `overrideAttrs`:

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "metal-toolchain";
  version = "32023.921";
  
  decryptionKey = "BZmjitxr92cS+2KO6/I6/UU7o5BSVa8AitWhz8spV8Y=";

  src = fetchurl {
    url = "https://updates.cdn-apple.com/MobileAssets2026/mobileassets/022-22694/A83C2B89-364B-4954-A45C-B86E3193F828/com_apple_MobileAsset_MetalToolchain/E0AAC6EC-858D-41B2-91C3-3E653FC184CD.aar";
    hash = "sha256-EuROgEfKis5q8/920oAOTEWy4kXxXCT+60dXQA7p7wk=";
  };

  nativeBuildInputs = [
    ipsw
    _7zz
  ];

  unpackPhase = ''
    runHook preUnpack

    ipsw ota extract --key-val '${finalAttrs.decryptionKey}' --output . --pattern 'AssetData/Restore/.*\.dmg$' --confirm "$src"
```
