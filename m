From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Sun, 04 Oct 2026 14:40:11 +0000
Message-ID: <478061.rc4178097358@nixpkgs.nixlore.dev>
In-Reply-To: <478061.patch.75c2ecf78057@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev> <478061.patch.75c2ecf78057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#discussion_r4178097358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
> @@ -170,10 +210,13 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postInstall = lib.optionalString enableDocs ''
> -    pushd ../../${xyce_src.name}
> +    pushd ../../${finalAttrs.passthru.xyce_src.name}
> +
> +    VER_MAJOR_MINOR=${lib.versions.majorMinor finalAttrs.version}

```suggestion
```
