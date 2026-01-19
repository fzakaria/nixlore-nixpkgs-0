From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: add meilisearch support
Date: Mon, 19 Jan 2026 10:31:43 +0000
Message-ID: <481465.rc2704170877@nixpkgs.nixlore.dev>
In-Reply-To: <481465.patch.a81e104c674d@nixpkgs.nixlore.dev>
References: <481465@nixpkgs.nixlore.dev> <481465.patch.a81e104c674d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481465#discussion_r2704170877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -155,6 +156,21 @@ in
> [...]
>      enableLocalDB = lib.mkEnableOption "a local mongodb instance";
> +
> +    meilisearch = lib.mkOption {
> +      type = lib.types.submodule {
> +        options = {
> +          enable = lib.mkEnableOption ''
> +            and configure Meilisearch locally for Librechat.
> +            You will manually need to set `services.meilisearch.masterKeyFile`.

```suggestion
            You will manually need to set `services.meilisearch.masterKeyFile`
```
I would recommend to just use mkOption to not have to fiddle with the pre and suffixed description.
