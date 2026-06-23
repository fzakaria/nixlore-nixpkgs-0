From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "pkgs-lib/formats: Use .attrs.json where possible"
Date: Tue, 23 Jun 2026 16:39:44 +0000
Message-ID: <534609.rc3461385376@nixpkgs.nixlore.dev>
In-Reply-To: <534609.rc3460784053@nixpkgs.nixlore.dev>
References: <534609@nixpkgs.nixlore.dev> <534609.rc3460784053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534609#discussion_r3461385376
X-GitHub-Login: YorikSar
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

Added a comment and a shouldFail test.
