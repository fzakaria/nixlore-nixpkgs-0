From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Fri, 02 Jan 2026 08:43:32 +0000
Message-ID: <475423.rc2657075373@nixpkgs.nixlore.dev>
In-Reply-To: <475423.rc2655471382@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.rc2655471382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2657075373
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -174,6 +208,80 @@ in
>            '';
>          };
>  
> +        storage = {
> +          local = lib.mkOption {
> +            type = lib.types.str;

Are you sure about this? Perhaps I'm misunderstanding what you mean but I'm not aware of this `types.path`'s behavior. For instance `services.transmission.settings.download-dir` is a `types.path` and obviously its content is not copied into the store.
Perhaps you meant `builtins.path`?
