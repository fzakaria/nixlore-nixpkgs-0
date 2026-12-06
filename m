From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slimetora: init at 1.5.3
Date: Sun, 06 Dec 2026 22:33:51 +0000
Message-ID: <593281.rc4819212730@nixpkgs.nixlore.dev>
In-Reply-To: <593281.patch.5c23b0a2fd35@nixpkgs.nixlore.dev>
References: <593281@nixpkgs.nixlore.dev> <593281.patch.5c23b0a2fd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593281#discussion_r4819212730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimetora/package.nix b/pkgs/by-name/sl/slimetora/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +      startupWMClass = "slimetora";
> +    })
> +  ];
> +
> +  postInstall = ''
> +    install -Dm444 $src/docs/icon.png $out/share/icons/hicolor/512x512/apps/${finalAttrs.pname}.png
> +
> +    makeWrapper ${electron}/bin/electron $out/bin/${finalAttrs.pname} \

Using pname like this is an anti pattern, please use the literal string. Also above
