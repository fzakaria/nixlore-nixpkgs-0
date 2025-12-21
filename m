From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: fix model linking
Date: Sun, 21 Dec 2025 13:01:39 +0000
Message-ID: <472784.rc2637809759@nixpkgs.nixlore.dev>
In-Reply-To: <472784.patch.a98688bd578b@nixpkgs.nixlore.dev>
References: <472784@nixpkgs.nixlore.dev> <472784.patch.a98688bd578b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472784#discussion_r2637809759
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photoprism/package.nix b/pkgs/by-name/ph/photoprism/package.nix
> @@ -84,10 +84,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    mkdir -p ${assets_path}/models
> +    ln -s ${frontend}/assets/models/* ${assets_path}/models
> +
>      # install tensorflow models
> -    ln -s ${nasnet}/nasnet ${assets_path}
> -    ln -s ${nsfw}/nsfw ${assets_path}
> -    ln -s ${facenet}/facenet ${assets_path}
> +    ln -s ${nasnet}/nasnet ${assets_path}/models

```suggestion
    ln -s ${nasnet}/nasnet ${assets_path}/models/
```

There should be a trailing slash to make it clear that we install into the folder
