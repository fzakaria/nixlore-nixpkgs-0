From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {go,go_latest}: Default to gccgo on platforms that normal Go doesn't support
Date: Thu, 27 Nov 2025 18:48:59 +0000
Message-ID: <461644.rc2569770338@nixpkgs.nixlore.dev>
In-Reply-To: <461644.rc2568546751@nixpkgs.nixlore.dev>
References: <461644@nixpkgs.nixlore.dev> <461644.rc2568546751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461644#discussion_r2569770338
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8793,11 +8793,23 @@ with pkgs;
> [...]
>    # the unversioned attributes should always point to the same go version
> -  go = go_1_25;
> -  buildGoModule = buildGo125Module;
> +  go =
> +    let
> +      normalGo = go_1_25;
> +    in
> +    if (lib.meta.availableOn stdenv.hostPlatform normalGo) then normalGo else gccgo;

As part of the Go team, I'd rather not want to have this upstream. People with a genuin interest in such exotic platforms will likely be able to just override it downstream as needed, won't they?
