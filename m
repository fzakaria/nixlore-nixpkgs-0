From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "pkgs-lib/formats: Use .attrs.json where possible"
Date: Tue, 23 Jun 2026 15:06:52 +0000
Message-ID: <534609.rc3460784053@nixpkgs.nixlore.dev>
In-Reply-To: <534609.patch.efdeeebcb912@nixpkgs.nixlore.dev>
References: <534609@nixpkgs.nixlore.dev> <534609.patch.efdeeebcb912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534609#discussion_r3460784053
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -960,8 +960,8 @@ optionalAttrs allowAliases aliases
>                  python3
>                  black
>                ];
> -              imports = toJSON (value._imports or [ ]);
> -              value = toJSON (removeAttrs value [ "_imports" ]);
> +              imports = value._imports or [ ];
> +              value = removeAttrs value [ "_imports" ];

This is fine, because:
1. `pythonVars` type is `attrsOf` so null values fail type-checking
2. The existing code already assumes `removeAttrs value []` is safe

Out of scope, but a future PR may wish to assert `isAttrs value`, because it is possible someone uses `(formats.pythonVars {}).generate` directly, without using its type for type-checking.
