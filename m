From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf: add `meta.pkgConfigModules`, split outputs
Date: Sun, 06 Sep 2026 20:27:35 +0000
Message-ID: <560607.rc3945177232@nixpkgs.nixlore.dev>
In-Reply-To: <560607.patch.dc3cf5062f4c@nixpkgs.nixlore.dev>
References: <560607@nixpkgs.nixlore.dev> <560607.patch.dc3cf5062f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560607#discussion_r3945177232
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
> @@ -197,5 +207,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      maintainers = with lib.maintainers; [ GaetanLepage ];
>      mainProgram = "protoc";
> +    pkgConfigModules = [
> +      "protobuf"
> +      "protobuf_lite"
> +    ]
> +    ++ lib.optional (lib.versionAtLeast version "22") "utf8_range"
> +    ++ lib.optional (lib.versionAtLeast version "27") "upb";

```suggestion
    ++ lib.optionals (lib.versionAtLeast version "22") [
      "utf8_range"
    ]
    ++ lib.optionals (lib.versionAtLeast version "27") [
     "upb"
    ];
```
Nit, prefer `lib.optionals`.
