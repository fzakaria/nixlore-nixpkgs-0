From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Thu, 22 Jan 2026 07:54:34 +0000
Message-ID: <481927.rc2715725415@nixpkgs.nixlore.dev>
In-Reply-To: <481927.rc2713009150@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.rc2713009150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2715725415
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,459 @@
> [...]
> +        ${loadCreds}
> +        ${optionalString (usePostgres && cfg.database.createLocally)
> +          # bash
> +          ''
> +            until ${pkgs.postgresql}/bin/pg_isready -p ${toString cfg.database.port}; do
> +              echo "Waiting for PostgreSQL..."
> +              sleep 1
> +            done

added a 30s timeout
