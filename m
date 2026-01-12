From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Mon, 12 Jan 2026 17:43:24 +0000
Message-ID: <479132.rc2683266966@nixpkgs.nixlore.dev>
In-Reply-To: <479132.patch.b962807d0c2a@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev> <479132.patch.b962807d0c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#discussion_r2683266966
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    openssl
> +    webkitgtk_4_1
> +  ];
> +
> +  strictDeps = true;
> +
> +  preBuild = ''
> +    rsync --archive --chmod=Du+w,Fu+w ${finalAttrs.node_modules}/{node_modules,packages} .

Can't you just use


```suggestion
    cp -R ${node_modules}/. .
```

which would remove the dependency on `rsync`?
