From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thorium-reader: init at 3.2.2
Date: Tue, 23 Sep 2025 01:40:14 +0000
Message-ID: <443639.rc2370792583@nixpkgs.nixlore.dev>
In-Reply-To: <443639.patch.639cede29296@nixpkgs.nixlore.dev>
References: <443639@nixpkgs.nixlore.dev> <443639.patch.639cede29296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443639#discussion_r2370792583
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thorium-reader/package.nix b/pkgs/by-name/th/thorium-reader/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ YodaDaCoda ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];

```suggestion
    platforms = lib.platforms.all;
```

Relying on the fact that `electron` will fail to build on unsupported platforms, you can simply put `platforms.all` here unless there are some special reasons for more platform restrictions.
