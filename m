From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Tue, 27 Jan 2026 10:44:58 +0000
Message-ID: <481927.rc2731392763@nixpkgs.nixlore.dev>
In-Reply-To: <481927.rc2712998977@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.rc2712998977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2731392763
X-GitHub-Login: phanirithvij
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

I think this is fine. Let me know if this is a blocker.
