From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpgframework: init at 5.6.1; commlink6: init at 1.14.0
Date: Mon, 30 Nov 2026 15:04:36 +0000
Message-ID: <589177.rc4741032616@nixpkgs.nixlore.dev>
In-Reply-To: <589177.rc4720937545@nixpkgs.nixlore.dev>
References: <589177@nixpkgs.nixlore.dev> <589177.rc4720937545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589177#discussion_r4741032616
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpgframework/package.nix b/pkgs/by-name/rp/rpgframework/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    homepage = "https://www.rpgframework.de";
> +    downloadPage = "https://bitbucket.org/rpgframework-cloud/rpgframework/src/master/";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ guelakais ];
> +    platforms = with lib.platforms; [
> +      linux
> +      windows
> +    ];

`meta.platforms` is about on what platforms we, as nixpkgs, support this package, not about what upstream supports. If your package doesn't build on that platform, then there is no point in indicating support for it in `meta.platforms`.

Not even maven itself has a `*-windows` platform in its `meta.platforms`. `buildMavenPackage` already sets `meta.platforms` of packages built with it to `maven.meta.platforms` by default, so unless there is a good reason to deviate from that, please keep the default by not setting `meta.platforms` manually.
