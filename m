From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 21:31:08 +0000
Message-ID: <573013.rc4319078882@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4319078882
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/affine-server.nix b/nixos/modules/services/web-apps/affine-server.nix
> @@ -0,0 +1,484 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = cfg.settings.server.host != "";
> +        message = "AFFiNE server host must be set to a FQDN.";
> +      }
> +      {
> +        assertion = cfg.database.createLocally -> cfg.user == cfg.database.name;
> +        message = "services.affine-server.user must equal services.affine-server.database.name when database.createLocally is enabled (PostgreSQL peer authentication over the Unix socket).";

```suggestion
        assertion =
          cfg.database.createLocally
          -> (cfg.user == cfg.database.user && cfg.database.user == cfg.database.name);
        message = "When database.createLocally is enabled, services.affine-server.user, database.user and database.name must be equal (PostgreSQL peer authentication).";
```

peer auth needs the system user to match the DB user to match the database name
