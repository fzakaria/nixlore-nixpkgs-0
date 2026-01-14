From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarenamer: init at 5.10.1; shoko: add plugin test
Date: Wed, 14 Jan 2026 22:23:36 +0000
Message-ID: <480095.rc2692276559@nixpkgs.nixlore.dev>
In-Reply-To: <480095.patch.3495148bb03b@nixpkgs.nixlore.dev>
References: <480095@nixpkgs.nixlore.dev> <480095.patch.3495148bb03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480095#discussion_r2692276559
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luarenamer/package.nix b/pkgs/by-name/lu/luarenamer/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nugetDeps = ./deps.json;
> +  projectFile = "LuaRenamer/LuaRenamer.csproj";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/Mik1ll/LuaRenamer";
> +    changelog = "https://github.com/Mik1ll/LuaRenamer/releases/tag/${finalAttrs.version}";

Current one is 404, also `src.tag` is preferred if possible.
To test this, you can evaluate the attribute to get the changelog link: `nix eval -f . luarenamer.meta.changelog`.

```nix
    changelog = "https://github.com/Mik1ll/LuaRenamer/releases/tag/${finalAttrs.src.tag}";
```
