From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add Krisp patcher
Date: Sat, 11 Apr 2026 15:35:51 +0000
Message-ID: <506089.rc3068219426@nixpkgs.nixlore.dev>
In-Reply-To: <506089.rc3067849376@nixpkgs.nixlore.dev>
References: <506089@nixpkgs.nixlore.dev> <506089.rc3067849376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089#discussion_r3068219426
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/deploy-krisp.py b/pkgs/applications/networking/instant-messengers/discord/deploy-krisp.py
> @@ -0,0 +1,90 @@
> [...]
> +    marker = dest / MARKER
> +    if not node.exists() or not marker.exists():
> +        return True
> +    try:
> +        stored_hash = marker.read_text().strip()
> +    except OSError:
> +        return True
> +    return stored_hash != _file_hash(node)

It's already handled, `needs_deploy` returns `True`, `main()` wipes `dest` and re-copies from the nix store, added a comment to clarify
