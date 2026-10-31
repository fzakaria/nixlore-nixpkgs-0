From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zulu{8,11,17,21,25,27}: update, add updateScript
Date: Sat, 31 Oct 2026 19:26:18 +0000
Message-ID: <581020.rc4433013108@nixpkgs.nixlore.dev>
In-Reply-To: <581020.patch.39d41315a430@nixpkgs.nixlore.dev>
References: <581020@nixpkgs.nixlore.dev> <581020.patch.39d41315a430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581020#discussion_r4433013108
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
> @@ -32,23 +32,9 @@
>    ffmpeg,
>  }:
>  let
> +  dists = (lib.importJSON ./sources/${featureVersion}.json).${if enableJavaFX then "fx" else "jdk"};

```suggestion
  dists = (lib.importJSON ./sources + "/${featureVersion}.json").${if enableJavaFX then "fx" else "jdk"};
```
This is the way it is done in other files. I think for older Nix compatibility
