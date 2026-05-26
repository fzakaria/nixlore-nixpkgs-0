From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: fix build on Darwin
Date: Tue, 26 May 2026 13:47:57 +0000
Message-ID: <524323.rc3304134602@nixpkgs.nixlore.dev>
In-Reply-To: <524323.patch.4513cdf164f0@nixpkgs.nixlore.dev>
References: <524323@nixpkgs.nixlore.dev> <524323.patch.4513cdf164f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524323#discussion_r3304134602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rclone/package.nix b/pkgs/by-name/rc/rclone/package.nix
> @@ -38,9 +39,13 @@ buildGoModule (finalAttrs: {
>      makeWrapper
>    ];
>  
> -  buildInputs = lib.optional enableCmount fuse3;
> +  buildInputs = lib.optional enableCmount (
> +    if stdenv.hostPlatform.isDarwin then macfuse-stubs else fuse3
> +  );

We do not need that, fuse3 is an alias to macfuse-stubs

```
8296:  fuse3 = lowPrio (
8297-    if stdenv.hostPlatform.isDarwin then
8298:      macfuse-stubs.override { isFuse3 = true; }
8299-    else
8300-      fusePackages.fuse_3
8301-  );
```
