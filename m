From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: add meilisearch support
Date: Mon, 19 Jan 2026 11:00:31 +0000
Message-ID: <481465.rc2704270510@nixpkgs.nixlore.dev>
In-Reply-To: <481465.rc2704180068@nixpkgs.nixlore.dev>
References: <481465@nixpkgs.nixlore.dev> <481465.rc2704180068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481465#discussion_r2704270510
X-GitHub-Login: gepbird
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

I wanted to do this initially, but the problem is if we add more of these feature options, we will have multiple `services.librechat` declerations which nix doesnt allow, e.g:
```nix
    services.librechat.env.MONGO_URI = lib.mkIf cfg.enableLocalDB "mongodb://localhost:27017";

    services.librechat = lib.mkIf cfg.meilisearch.enable {
      credentials.MEILI_MASTER_KEY = meiliCfg.masterKeyFile;
      env = {
        MEILI_HOST = "http://${meiliCfg.settings.http_addr}";
        SEARCH = true;
      };
    };
```

```console
Duplicated name definition 281:14:1263  duplicated_key
```

Do you think we should wrap each config guarded by a feature (like `cfg.meilisearch.enable` and `cfg.enableLocalDB`) into an attrset and combine them with `lib.mkMerge` instead, or keep the current style? I'm slightly leaning towards keeping the current, as I found many `mkMerge`s a little hard to read, but I'm also happy to adopt that :)
