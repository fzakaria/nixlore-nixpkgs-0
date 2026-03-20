From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Fri, 20 Mar 2026 12:30:52 +0000
Message-ID: <500971.rc2965516575@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc2954359002@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc2954359002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2965516575
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -100,6 +125,73 @@ def validate_mounts(pattern: Pattern) -> List[Tuple[PathString, PathString, bool
> [...]
> +    inputs: Iterable[Tuple[PathString, PathString, bool]],
> +) -> List[Tuple[PathString, PathString]]:
> +    queue: Deque[Tuple[PathString, PathString, bool]] = deque(inputs)
> +    unique_mounts: Set[Tuple[PathString, PathString]] = set()
> +    mounts: List[Tuple[PathString, PathString]] = []
> +
> +    while queue:
> +        guest_path_str, host_path_str, follow_symlinks = queue.popleft()

Ofc they can, but often they are relative. Any case, peanuts not worth optimization. Just something that caught my eye because of your other comments
