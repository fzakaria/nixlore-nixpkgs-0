From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-required-mounts: correctly handle relative paths in symlink_targets()
Date: Tue, 17 Mar 2026 17:45:40 +0000
Message-ID: <500772.rc2948507357@nixpkgs.nixlore.dev>
In-Reply-To: <500772.patch.3b46d2340484@nixpkgs.nixlore.dev>
References: <500772@nixpkgs.nixlore.dev> <500772.patch.3b46d2340484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500772#discussion_r2948507357
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -149,13 +171,17 @@ def entrypoint():
>  
>      parsed_drv = parsed_drv[canon_drv_path]
>      required_features = get_required_system_features(parsed_drv)
> -    required_features = list(filter(known_features.__contains__, required_features))
> +    required_features = list(

Uh, accidentally ran `black`, maybe let it be
