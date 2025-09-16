From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grooveauthor: init at 1.1.3
Date: Tue, 16 Sep 2025 17:37:43 +0000
Message-ID: <443511.rc2353204972@nixpkgs.nixlore.dev>
In-Reply-To: <443511.r3231026074@nixpkgs.nixlore.dev>
References: <443511@nixpkgs.nixlore.dev> <443511.r3231026074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443511#discussion_r2353204972
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grooveauthor-bin/package.nix b/pkgs/by-name/gr/grooveauthor-bin/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    })
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin $out/share/icons/hicolor/scalable/apps
> +    rm grooveauthor/GrooveAuthor.desktop
> +    mv grooveauthor/Icon.svg $out/share/icons/hicolor/scalable/apps/GrooveAuthor.svg

When just moving one file, rather than doing `mkdir ... && mv ...` just use `install -D ...`
```suggestion
    rm grooveauthor/GrooveAuthor.desktop
    install -Dm444 grooveauthor/Icon.svg "$out/share/icons/hicolor/scalable/apps/GrooveAuthor.svg"
```
