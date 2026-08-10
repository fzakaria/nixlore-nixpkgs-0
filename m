From: "okwilkins" <okwilkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Mon, 10 Aug 2026 22:40:03 +0000
Message-ID: <550774.rc3753948755@nixpkgs.nixlore.dev>
In-Reply-To: <550774.rc3753868476@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev> <550774.rc3753868476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#discussion_r3753948755
X-GitHub-Login: okwilkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,220 @@
> [...]
> +    done
> +    for path in docs examples skills; do
> +      cp -R "packages/coding-agent/$path" "$packageDir/packages/coding-agent/$path"
> +    done
> +
> +    # The kernel bootstrap runs uv python install 3.11 explicitly when no kernel
> +    # venv exists yet (bootstrap.ts), never blocks it and breaks first run.
> +    # manual allows explicit installs while preventing surprise auto-downloads.

Ah using Nix to do it, rather than making an upstream change? I think they are probably swamped with the amount of PRs going their way, so probably a good way of going around it...

Suppose it really hinges on if introducing brittleness is worth removing the redundant 30MB Python download? I suppose it's more 'Nix' to do it your way. I'll play around with it tomorrow.
