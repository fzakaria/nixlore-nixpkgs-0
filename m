From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fs-watcher-lsp: init at 0.1.0
Date: Fri, 27 Mar 2026 09:36:41 +0000
Message-ID: <503907.rc2999945325@nixpkgs.nixlore.dev>
In-Reply-To: <503907.patch.54d7fa089bb2@nixpkgs.nixlore.dev>
References: <503907@nixpkgs.nixlore.dev> <503907.patch.54d7fa089bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503907#discussion_r2999945325
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fs-watcher-lsp/package.nix b/pkgs/by-name/fs/fs-watcher-lsp/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nix-update-script,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "fs-watcher-lsp";
> +  version = "0.1.0";
> +
> +  src = fetchCrate {
> +    inherit version;

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "fs-watcher-lsp";
  version = "0.1.0";

  src = fetchCrate {
    version = finalAttrs.version;
```
