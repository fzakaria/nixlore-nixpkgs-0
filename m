From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Tue, 17 Nov 2026 07:57:20 +0000
Message-ID: <568938.rc4596788369@nixpkgs.nixlore.dev>
In-Reply-To: <568938.patch.107849d55e2c@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.patch.107849d55e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4596788369
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/liberaforms/default.nix b/nixos/modules/services/networking/liberaforms/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +        "network.target"
> +        "postgresql.target"
> +      ];
> +      environment = {
> +        PGHOST = "/run/postgresql";
> +        PGDATABASE = "liberaforms";
> +        ENV_FILE = settingsFile;
> +        UPLOADS_DIR = "/var/lib/liberaforms/uploads";

Use systemd env variable

```suggestion
        UPLOADS_DIR = "%S/liberaforms/uploads";
```
