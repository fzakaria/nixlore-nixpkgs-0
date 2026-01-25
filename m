From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephgui-wry: init at 5.4.1
Date: Sun, 25 Jan 2026 01:05:35 +0000
Message-ID: <471304.rc2724749794@nixpkgs.nixlore.dev>
In-Reply-To: <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
References: <471304@nixpkgs.nixlore.dev> <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471304#discussion_r2724749794
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gephgui-wry/package.nix b/pkgs/by-name/ge/gephgui-wry/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  };
> +
> +  gephgui = buildNpmPackage {
> +    pname = "gephgui";
> +    inherit (finalAttrs) version src;
> +
> +    sourceRoot = "${finalAttrs.src.name}/gephgui-wry/gephgui";
> +    npmDepsHash = "sha256-dGzmdvzKp/JHCgDf3NJb0oolgW4Y/spagzpeVpMF28w=";

When rebasing this PR to master, the build fails, as the default nodejs version has changed from 22 (this PR's base branch) to 24 (master), which has a bug.

```suggestion
    npmDepsHash = "sha256-dGzmdvzKp/JHCgDf3NJb0oolgW4Y/spagzpeVpMF28w=";
    
    # npm dependency install fails with nodejs_24: https://github.com/NixOS/nixpkgs/issues/474535
    nodejs = nodejs_22;
```
