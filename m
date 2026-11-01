From: "yazeed" <yazeed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proc-cli: init at 2.4.0
Date: Sun, 01 Nov 2026 22:19:07 +0000
Message-ID: <581248.rc4437590805@nixpkgs.nixlore.dev>
In-Reply-To: <581248.rc4434392498@nixpkgs.nixlore.dev>
References: <581248@nixpkgs.nixlore.dev> <581248.rc4434392498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581248#discussion_r4437590805
X-GitHub-Login: yazeed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proc-cli/package.nix b/pkgs/by-name/pr/proc-cli/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  meta = {
> +    description = "Semantic CLI tool for process management. Target by port, PID, name or path";
> +    homepage = "https://proc-cli.com";
> +    changelog = "https://github.com/yazeed/proc-cli/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    mainProgram = "proc";
> +    maintainers = with lib.maintainers; [ yazeed ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

thanks, I left it explicit on purpose: `unix` also covers openbsd, illumos, cygwin and redox, where proc has no port reader, so it would fail to build there. 2.2.0 (now in this PR) adds freebsd and netbsd, so the list is `linux ++ darwin ++ freebsd ++ netbsd`.
