From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: fix build on s390x
Date: Tue, 24 Mar 2026 13:01:30 +0000
Message-ID: <502917.rc2981401289@nixpkgs.nixlore.dev>
In-Reply-To: <502917.patch.23ee096620ec@nixpkgs.nixlore.dev>
References: <502917@nixpkgs.nixlore.dev> <502917.patch.23ee096620ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502917#discussion_r2981401289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -46,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
>        hash = "sha256-uzKaCizQJ00FUZ1hxmfAYuBpkNcuEl7i36jeZPARnRY=";
>      };
>  
> +  # https://github.com/madler/zlib/pull/1171
> +  patches = lib.optional stdenv.hostPlatform.isS390x ./export-variable.patch;

```suggestion
  patches = [
    # https://github.com/madler/zlib/pull/1171
    ./export-variable.patch
  ];
```
otherwise the patch might not apply on the next update
