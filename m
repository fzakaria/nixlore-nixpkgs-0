From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: drop dev output from mpv-unwrapped
Date: Thu, 03 Sep 2026 13:19:53 +0000
Message-ID: <523500.rc3924964588@nixpkgs.nixlore.dev>
In-Reply-To: <523500.patch.83b0650b9194@nixpkgs.nixlore.dev>
References: <523500@nixpkgs.nixlore.dev> <523500.patch.83b0650b9194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523500#discussion_r3924964588
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv/package.nix b/pkgs/by-name/mp/mpv/package.nix
> @@ -107,8 +107,7 @@ symlinkJoin {
>    pname = "mpv-with-scripts";
>    inherit (mpv-unwrapped) version;
>  
> -  # TODO: don't link all mpv outputs
> -  paths = [ mpv-unwrapped.all ];
> +  paths = map (m: mpv-unwrapped.${m}) (lib.filter (o: o != "dev") mpv-unwrapped.outputs);

Nit:

```suggestion
  paths = map (m: mpv-unwrapped.${m}) (lib.remove "dev" mpv-unwrapped.outputs);
```
