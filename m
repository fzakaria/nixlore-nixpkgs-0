From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: use nix-env --list-generations everywhere
Date: Mon, 19 Oct 2026 17:17:56 +0000
Message-ID: <567183.rc4316708601@nixpkgs.nixlore.dev>
In-Reply-To: <567183.patch.27451074f3db@nixpkgs.nixlore.dev>
References: <567183@nixpkgs.nixlore.dev> <567183.patch.27451074f3db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567183#discussion_r4316708601
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -540,14 +513,20 @@ def get_generation_info(generation: Generation) -> GenerationJson:
>              current=generation.current,
>          )
>  
> -    # This can be surprisingly slow, especially with lots of generations,
> -    # but it is basically IO work so we can run in parallel
> -    with ThreadPoolExecutor() as executor:

Removing this, calling SSH inside an executor is probably a bad idea.
