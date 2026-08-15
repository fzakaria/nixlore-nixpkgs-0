From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vellum: init at 0.6.0, nixos/vellum: init module
Date: Sat, 15 Aug 2026 02:01:29 +0000
Message-ID: <552415.rc3788197547@nixpkgs.nixlore.dev>
In-Reply-To: <552415.patch.256268f3fb92@nixpkgs.nixlore.dev>
References: <552415@nixpkgs.nixlore.dev> <552415.patch.256268f3fb92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552415#discussion_r3788197547
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vellum/package.nix b/pkgs/by-name/ve/vellum/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    description = "Live screen annotation overlay for Wayland";
> +    homepage = "https://github.com/greyxp1/vellum";
> +    changelog = "https://github.com/greyxp1/vellum/releases/tag/v${finalAttrs.version}";
> +    downloadPage = "https://github.com/greyxp1/vellum/releases";
> +    license = with lib.licenses; [
> +      isc
> +      mit
> +    ];

```suggestion
    license =
      with lib.licenses;
      AND [
        isc
        mit
      ];
```
since afaik you need both to match the license as written, we should use the `lib.licenses.AND` specifier. (and take nixfmt's awful formatting for it…)
