From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Thu, 05 Feb 2026 20:16:12 +0000
Message-ID: <485285.rc2770972202@nixpkgs.nixlore.dev>
In-Reply-To: <485285.r3759223541@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.r3759223541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2770972202
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n-task-runner/package.nix b/pkgs/by-name/n8/n8n-task-runner/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  node-gyp,
> +  cctools,
> +  xcbuild,
> +  makeWrapper,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "n8n-task-runner";
> +  version = "2.4.4";

If we don't want to go with a separate package, we should consider syncing this package's version (and src) with n8n's.
```suggestion
  inherit (n8n) version;
```
