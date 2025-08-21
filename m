From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5: fix svg loading
Date: Thu, 21 Aug 2025 23:53:15 +0000
Message-ID: <428697.rc2292372932@nixpkgs.nixlore.dev>
In-Reply-To: <428697.rc2252014451@nixpkgs.nixlore.dev>
References: <428697@nixpkgs.nixlore.dev> <428697.rc2252014451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428697#discussion_r2292372932
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -25,10 +26,15 @@ symlinkJoin {
> [...]
> +    librsvg
> +  ];
> +
>    nativeBuildInputs = [ makeBinaryWrapper ];
>  
>    postBuild = ''
>      wrapProgram $out/bin/fcitx5 \
> +      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \

See `doc/languages-frameworks/gnome.section.md`, this is tricky.....
