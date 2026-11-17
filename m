From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart_1_0: 1.0.0 -> 1.1.1; stalwart_1_0.webui: 2.0.0 -> 2.0.5; stalwart_1_0.spam-filter: 3.0.3 -> 3.0.4; stalwart_1_0: rename to `stalwart_1`; stalwart_1_0.webui: rename to `stalwart_1.webui`; stalwart_1_0.spam-filter: rename to `stalwart_1.spam-filter`
Date: Tue, 17 Nov 2026 21:59:20 +0000
Message-ID: <582349.rc4606346578@nixpkgs.nixlore.dev>
In-Reply-To: <582349.patch.54c8b4ff25c3@nixpkgs.nixlore.dev>
References: <582349@nixpkgs.nixlore.dev> <582349.patch.54c8b4ff25c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582349#discussion_r4606346578
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_1/package.nix b/pkgs/by-name/st/stalwart_1/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    inherit rocksdb; # make used rocksdb version available (e.g., for backup scripts)
> +    webui = callPackage ./webui.nix { };
> +    spam-filter = callPackage ./spam-filter.nix { };
> +    # subpackages have distinct version numbers, so we can't use nix-update's `--subpackage`
> +    updateScript = _experimental-update-script-combinators.sequence [
> +      (nix-update-script { })
> +      (nix-update-script { attrPath = "stalwart_1_0.webui"; })
> +      (nix-update-script { attrPath = "stalwart_1_0.spam-filter"; })

```suggestion
      (nix-update-script { attrPath = "stalwart_1.webui"; })
      (nix-update-script { attrPath = "stalwart_1.spam-filter"; })
```
