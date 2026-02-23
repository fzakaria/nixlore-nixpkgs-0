From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tea: 0.11.1 -> 0.12.0
Date: Mon, 23 Feb 2026 14:33:57 +0000
Message-ID: <492266.rc2841186023@nixpkgs.nixlore.dev>
In-Reply-To: <492266.patch.daf841152873@nixpkgs.nixlore.dev>
References: <492266@nixpkgs.nixlore.dev> <492266.patch.daf841152873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492266#discussion_r2841186023
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tea/package.nix b/pkgs/by-name/te/tea/package.nix
> @@ -8,20 +8,33 @@
> [...]
> +    "-X code.gitea.io/tea/modules/version.Version=${finalAttrs.version}"
> +    "-X code.gitea.io/tea/modules/version.Tags=nixpkgs"
> +    "-X code.gitea.io/tea/modules/version.SDK=0.23.2"
> +  ];
> +
> +  preCheck = ''
> +    export HOME="$(mktemp -d)"
> +  '';

Use `writableTmpDirAsHomeHook`
