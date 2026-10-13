From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: Package `fennel` separately from luarocks packages, replacing `luaPackages.fennel`
Date: Tue, 13 Oct 2026 23:49:52 +0000
Message-ID: <572037.rc4265287290@nixpkgs.nixlore.dev>
In-Reply-To: <572037.patch.db662a4a3f74@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev> <572037.patch.db662a4a3f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037#discussion_r4265287290
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fennel/package.nix b/pkgs/by-name/fe/fennel/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A lisp that compiles to Lua";

nitpick (non-blocking): [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/07099d1fecb35ce2b6724e12eb2187e0fa4f616c/pkgs/README.md#L502) asks that `meta.description` not start with an article.

```suggestion
    description = "Lisp that compiles to Lua";
```
