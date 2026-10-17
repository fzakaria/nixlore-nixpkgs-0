From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rea: init at 6.5.0
Date: Sat, 17 Oct 2026 17:27:58 +0000
Message-ID: <574658.rc4303726552@nixpkgs.nixlore.dev>
In-Reply-To: <574658.patch.1705388b713c@nixpkgs.nixlore.dev>
References: <574658@nixpkgs.nixlore.dev> <574658.patch.1705388b713c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574658#discussion_r4303726552
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    meta = {
> +      description = "Reverse engineer anything from your terminal or agent with one CLI and MCP server";
> +      homepage = "https://github.com/morluto/rea";
> +      changelog = "https://github.com/morluto/rea/releases/tag/rea-agents-${version}";
> +      license = lib.licenses.mit;
> +      mainProgram = "rea";
> +      maintainers = with lib.maintainers; [ luochen1990 ];
> +      platforms = lib.platforms.linux;

aarch64-darwin passes build, install check, MCP handshake, `capture-process`, and `doctor`.

```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
