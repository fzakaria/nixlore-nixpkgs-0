From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cozempic: init at 1.7.1
Date: Wed, 17 Jun 2026 11:14:53 +0000
Message-ID: <510534.rc3427657252@nixpkgs.nixlore.dev>
In-Reply-To: <510534.patch.0ff40c757d85@nixpkgs.nixlore.dev>
References: <510534@nixpkgs.nixlore.dev> <510534.patch.0ff40c757d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510534#discussion_r3427657252
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cozempic/package.nix b/pkgs/by-name/co/cozempic/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = {
> +    description = "Context cleaning CLI for Claude Code — prune bloat, protect agent teams from compaction";
> +    homepage = "https://github.com/Ruya-AI/cozempic";
> +    changelog = "https://github.com/Ruya-AI/cozempic/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "cozempic";
> +    maintainers = with lib.maintainers; [ junaidtitan ];
> +    platforms = lib.platforms.all;

`lib.platforms.all` is usually too broad for Python CLI packages in Nixpkgs-style repos, since it can imply support on platforms where Python tooling or the app isn’t expected to work (and may include non-Unix targets). Prefer `lib.platforms.unix` (common default for Python packages) or omit `platforms` if you don’t have a reason to override the default.
