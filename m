From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.5.3 -> 2.6.2
Date: Fri, 15 Aug 2025 02:41:20 +0000
Message-ID: <426186.rc2278111694@nixpkgs.nixlore.dev>
In-Reply-To: <426186.patch.8e3491d2c36f@nixpkgs.nixlore.dev>
References: <426186@nixpkgs.nixlore.dev> <426186.patch.8e3491d2c36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426186#discussion_r2278111694
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -252,14 +259,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +        ldflags = [
> +          "-s"
> +          "-w"
> +        ];
> +
> +        meta = {
> +          description = "Netdata MCP (modular collection platform) bridge for stdio and Go plugins";

This description is incorrect. https://github.com/netdata/netdata/tree/master/src/web/mcp explicitly states that "MCP" is an abbreviation of model context protocol in this context.

```suggestion
          description = "Netdata Model Context Protocol (MCP) Integration";
```
