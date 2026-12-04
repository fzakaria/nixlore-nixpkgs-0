From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Fri, 04 Dec 2026 10:59:29 +0000
Message-ID: <597271.rc4798892810@nixpkgs.nixlore.dev>
In-Reply-To: <597271.patch.3ff7b9020a98@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.patch.3ff7b9020a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4798892810
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204105929.yGV28lXt3c_GllFi12WO0364AtXxqe7aU8ywW5gIj50@z>

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -6,38 +6,103 @@
> [...]
> +    environmentFile = mkOption {
> +      type = nullOr (pathWith {
> +        inStore = false;
> +      });
> +      default = null;
> +      example = "/run/secrets/lk-jwt-service.env";
> +      description = ''
> +        Path to a file containing environment variables for lk-jwt-service.

```suggestion
        Path to a file containing environment variables for lk-jwt-service. This file does not need to be accessible to the service user.
```
