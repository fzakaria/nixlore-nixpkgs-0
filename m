From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-desktop: init at 25.04.9.2-2
Date: Mon, 09 Feb 2026 15:08:50 +0000
Message-ID: <485564.rc2783167872@nixpkgs.nixlore.dev>
In-Reply-To: <485564.patch.474b7b36c875@nixpkgs.nixlore.dev>
References: <485564@nixpkgs.nixlore.dev> <485564.patch.474b7b36c875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485564#discussion_r2783167872
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collabora-desktop/package.nix b/pkgs/by-name/co/collabora-desktop/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +
> +  patches = [
> +    # permissions fix for templates
> +    ./0001-template-copy-permissions-fix.patch
> +  ];
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} ${finalAttrs.npmRoot}/package-lock.json

package-lock.json was generated via `npm install --package-lock-only`

(make sure node_modules/ doesn't exist when regenerating it, there's bugs with "resolved" and "integrity" fields getting lost, https://github.com/npm/cli/issues/4263 https://github.com/npm/cli/issues/4460)
