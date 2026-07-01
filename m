From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.50.0 -> 0.51.0
Date: Wed, 01 Jul 2026 19:42:37 +0000
Message-ID: <537174.rc3508623885@nixpkgs.nixlore.dev>
In-Reply-To: <537174.patch.6a5ce8a41269@nixpkgs.nixlore.dev>
References: <537174@nixpkgs.nixlore.dev> <537174.patch.6a5ce8a41269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537174#discussion_r3508623885
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmw/package.nix b/pkgs/by-name/op/openmw/package.nix
> @@ -133,6 +134,10 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "OPENMW_OSX_DEPLOYMENT" isDarwin)
>    ];
>  
> +  env.LANG = "C.UTF-8";
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version-regex"
      "openmw-(.*)"
    ];
  };
```

Since they prefix the tag, this should be necessary.
