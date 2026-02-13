From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown-mcp: init at 0.1.5b1
Date: Fri, 13 Feb 2026 16:33:54 +0000
Message-ID: <488333.rc2805072339@nixpkgs.nixlore.dev>
In-Reply-To: <488333.rc2803955076@nixpkgs.nixlore.dev>
References: <488333@nixpkgs.nixlore.dev> <488333.rc2803955076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488333#discussion_r2805072339
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/markitdown-mcp/package.nix b/pkgs/by-name/ma/markitdown-mcp/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  passthru.updateScripts = gitUpdater { };
> +
> +  meta = {
> +    description = "An MCP server for the \"markitdown\" library";
> +    homepage = "https://github.com/microsoft/markitdown/tree/main/packages/markitdown-mcp";
> +    changelog = "https://github.com/microsoft/markitdown/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = python3.pkgs.markitdown.meta.maintainers;

best case would be if the mcp server was not even its own package as its the main use-case for markitdown. The actual conversion of documents into markdown is done through the dependencies anyway. 
I think this way makes sense has the mcp server is just a small interface and the main way of interacting with markitdown.

I think about it but I think it should better be changed if someone arrives and wants to maintain markitdown but not its mcp server. Even though upstream they are a single repo as well
