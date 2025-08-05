From: "Ev357" <Ev357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5: fix svg loading
Date: Tue, 05 Aug 2025 13:56:36 +0000
Message-ID: <428697.rc2254445226@nixpkgs.nixlore.dev>
In-Reply-To: <428697.rc2252014451@nixpkgs.nixlore.dev>
References: <428697@nixpkgs.nixlore.dev> <428697.rc2252014451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428697#discussion_r2254445226
X-GitHub-Login: Ev357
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

@SuperSandro2000 I'm not sure, because we would have to use either `wrapGAppsHook3` or `wrapGAppsHook4` and fcitx seems to support [all gtk versions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix#L10). Please correct me if i'm wrong about something.
