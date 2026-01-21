From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 15:08:54 +0000
Message-ID: <481927.rc2712998977@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2712998977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,459 @@
> [...]
> +      {
> +        assertion = cfg.database.createLocally -> usePostgres;
> +        message = "services.pdfding.database.createLocally is enabled but not database.type is not postgres";
> +      }
> +      {
> +        assertion = cfg.database.createLocally -> cfg.database.host == "";
> +        message = "services.pdfding.database.host must be empty when services.pdfding.database.createLocally is enabled";
> +      }

```suggestion
```
Just set that in config to empty string when createLocally is true and let it generate a conflict when it is set to something else.
