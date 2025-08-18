From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/immich: add support for VectorChord
Date: Mon, 18 Aug 2025 18:59:24 +0000
Message-ID: <428568.rc2283198797@nixpkgs.nixlore.dev>
In-Reply-To: <428568.patch.a9c17c34b1ca@nixpkgs.nixlore.dev>
References: <428568@nixpkgs.nixlore.dev> <428568.patch.a9c17c34b1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428568#discussion_r2283198797
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -248,27 +265,55 @@ in
> [...]
>  
>            ALTER SCHEMA public OWNER TO ${cfg.database.user};
> -          ALTER SCHEMA vectors OWNER TO ${cfg.database.user};
> +          ${lib.optionalString cfg.database.enableVectors "ALTER SCHEMA vectors OWNER TO ${cfg.database.user};"}
>            GRANT SELECT ON TABLE pg_vector_index_stat TO ${cfg.database.user};
>  
> -          ALTER EXTENSION vectors UPDATE;
> +          ${lib.concatMapStringsSep "\n" (ext: "ALTER EXTENSION \"${ext}\" UPDATE;") updateExtensions}

```suggestion
          ${lib.concatMapStringsSep "\n" (ext: "ALTER EXTENSION \"${ext}\" UPDATE;") createExtensions}
```
