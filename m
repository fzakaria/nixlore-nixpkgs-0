From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Thu, 22 Jan 2026 10:17:41 +0000
Message-ID: <481927.rc2716234629@nixpkgs.nixlore.dev>
In-Reply-To: <481927.rc2713007951@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.rc2713007951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2716234629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,459 @@
> [...]
> +    users.groups.${cfg.group} = { };
> +
> +    services.pdfding.envFiles = [ envFile ];
> +
> +    systemd.services.pdfding = {
> +      description = "PdfDing Web Service";
> +      after = [ "network.target" ];
> +      bindsTo = lib.optionals (usePostgres && cfg.database.createLocally) [ "postgresql.target" ];

From the others I think we want to set bindsTo on units that do the database initiation, not one that runs the service. I think we want to split those two things here.
