From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use native distribution
Date: Thu, 22 Jan 2026 09:54:41 +0000
Message-ID: <482591.rc2716153046@nixpkgs.nixlore.dev>
In-Reply-To: <482591.patch.9fd94165ec6c@nixpkgs.nixlore.dev>
References: <482591@nixpkgs.nixlore.dev> <482591.patch.9fd94165ec6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482591#discussion_r2716153046
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -5,54 +5,58 @@
> [...]
> -  # `claude-code` tries to auto-update by default, this disables that functionality.
> -  # https://docs.anthropic.com/en/docs/agents-and-tools/claude-code/overview#environment-variables
> -  # The DEV=true env var causes claude to crash with `TypeError: window.WebSocket is not a constructor`
>    postInstall = ''
>      wrapProgram $out/bin/claude \
>        --set DISABLE_AUTOUPDATER 1 \
> -      --unset DEV \
> +      --unset DEV

```suggestion
      # The DEV=true env var causes claude to crash with `TypeError: window.WebSocket is not a constructor`
      --unset DEV \
```

Not sure if this is still true.
