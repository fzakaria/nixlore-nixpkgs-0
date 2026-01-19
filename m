From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: add meilisearch support
Date: Mon, 19 Jan 2026 10:34:13 +0000
Message-ID: <481465.rc2704180068@nixpkgs.nixlore.dev>
In-Reply-To: <481465.patch.a81e104c674d@nixpkgs.nixlore.dev>
References: <481465@nixpkgs.nixlore.dev> <481465.patch.a81e104c674d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481465#discussion_r2704180068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -249,6 +273,11 @@ in
>  
>      services.librechat.env.MONGO_URI = lib.mkIf cfg.enableLocalDB "mongodb://localhost:27017";
>      services.mongodb.enable = lib.mkIf cfg.enableLocalDB true;
> +
> +    services.meilisearch.enable = lib.mkIf cfg.meilisearch.enable true;
> +    services.librechat.env.SEARCH = lib.mkIf cfg.meilisearch.enable true;
> +    services.librechat.env.MEILI_HOST = lib.mkIf cfg.meilisearch.enable "http://${meiliCfg.settings.http_addr}";
> +    services.librechat.credentials.MEILI_MASTER_KEY = lib.mkIf cfg.meilisearch.enable meiliCfg.masterKeyFile;

```suggestion
    services.librechat = lib.mkIf cfg.meilisearch.enable {
      credentials.MEILI_MASTER_KEY = meiliCfg.masterKeyFile;
      env = {
        MEILI_HOST = "http://${meiliCfg.settings.http_addr}";
        SEARCH = true;
      };
    };
```
