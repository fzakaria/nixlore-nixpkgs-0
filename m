From: "aster-void" <aster-void@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use native distribution
Date: Thu, 22 Jan 2026 10:13:28 +0000
Message-ID: <482591.rc2716219649@nixpkgs.nixlore.dev>
In-Reply-To: <482591.rc2716153046@nixpkgs.nixlore.dev>
References: <482591@nixpkgs.nixlore.dev> <482591.rc2716153046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482591#discussion_r2716219649
X-GitHub-Login: aster-void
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

The original issue seems to be closed as not planned https://github.com/anthropics/claude-code/issues/2059, but it did not reproduce so I think it's no more necessary here.
