From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation/podman: add completion for dockerCompat
Date: Thu, 02 Oct 2025 14:27:02 +0000
Message-ID: <446817.rc2399031398@nixpkgs.nixlore.dev>
In-Reply-To: <446817.patch.6f339bd25bac@nixpkgs.nixlore.dev>
References: <446817@nixpkgs.nixlore.dev> <446817.patch.6f339bd25bac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446817#discussion_r2399031398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -31,6 +32,12 @@ let
>            basename=$(basename $f | sed s/podman/docker/g)
>            ln -s $f $man/share/man/man1/$basename
>          done
> +

```suggestion
      '' + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
