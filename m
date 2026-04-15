From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inventree: add module services and test
Date: Wed, 15 Apr 2026 10:42:11 +0000
Message-ID: <508844.rc3085826343@nixpkgs.nixlore.dev>
In-Reply-To: <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
References: <508844@nixpkgs.nixlore.dev> <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508844#discussion_r3085826343
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,447 @@
> [...]
> +        systemd.services.inventree-setup = {
> +          description = "Inventree setup";
> +          wantedBy = [ "inventree.target" ];
> +          partOf = [ "inventree.target" ];
> +          after = lib.optional mysqlLocal "mysql.service" ++ lib.optional pgsqlLocal "postgresql.target";
> +          requires = lib.optional mysqlLocal "mysql.service" ++ lib.optional pgsqlLocal "postgresql.target";
> +          before = [
> +            "inventree-static.service"

```suggestion
```
