From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Thu, 25 Sep 2025 18:42:22 +0000
Message-ID: <442910.rc2380022156@nixpkgs.nixlore.dev>
In-Reply-To: <442910.patch.dbc8bbd921c2@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.patch.dbc8bbd921c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2380022156
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nextcloud/build-nextcloud-app.nix b/pkgs/build-support/nextcloud/build-nextcloud-app.nix
> @@ -0,0 +1,185 @@
> [...]
> +          fi
> +        '';
> +      }
> +    else
> +      null;
> +  composerAssets =
> +    if vendorHash != null then
> +      php.buildComposerProject2 (finalAttrs: {

```suggestion
      php.mkComposerVendor (finalAttrs: {
```
Should probably be this with some adjustments.
