From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Wed, 18 Mar 2026 15:34:03 +0000
Message-ID: <500971.rc2954343909@nixpkgs.nixlore.dev>
In-Reply-To: <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2954343909
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -149,41 +245,15 @@ def entrypoint():
> [...]
>      parsed_drv = parsed_drv[canon_drv_path]
>      required_features = get_required_system_features(parsed_drv)
> -    required_features = list(filter(known_features.__contains__, required_features))
> -
> -    patterns: List[Pattern] = list(
> -        pattern
> -        for pattern in allowed_patterns.values()
> -        for path in pattern["paths"]

This one's indeed embarrassing
