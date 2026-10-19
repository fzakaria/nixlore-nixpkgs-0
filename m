From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 22:04:46 +0000
Message-ID: <573013.rc4319345179@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.3747bad38151@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.3747bad38151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4319345179
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine-server/package.nix b/pkgs/by-name/af/affine-server/package.nix
> @@ -0,0 +1,252 @@
> [...]
> +      predeploy-startup = startupFailure "affine-server-predeploy" "Environment variable not found: DATABASE_URL.";
> +    };
> +
> +  meta = {
> +    description = "A privacy-focused, local-first, open-source, and ready-to-use alternative for Notion & Miro.";
> +    homepage = "https://affine.pro";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ vagahbond ];

```suggestion
    description = "Privacy-focused, local-first alternative to Notion and Miro (self-hosted server)";
    homepage = "https://affine.pro";
    changelog = "https://github.com/toeverything/AFFiNE/releases/tag/${finalAttrs.src.tag}";
    license = with lib.licenses; [
      mit
      mpl20
    ];
    maintainers = with lib.maintainers; [ vagahbond ];
    mainProgram = "affine-server";
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "aarch64-darwin"
    ];
```

* no leading article or trailing period in the description
* `mainProgram`/`platforms`/`changelog` were missing
* it seems that the community edition parts of `packages/backend` is MPL-2.0
