From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Sun, 30 Nov 2025 22:12:41 +0000
Message-ID: <458884.rc2574997334@nixpkgs.nixlore.dev>
In-Reply-To: <458884.rc2574799199@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.rc2574799199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2574997334
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.nix b/nixos/modules/services/networking/nextcloud-spreed-signaling.nix
> @@ -0,0 +1,569 @@
> [...]
> +            clients = mkSecretOptions {
> +              name = "internalsecret";
> +              path = "clients";
> +              description = ''
> +                Shared secret for connections from internal clients.
> +                This must be the same value as configured in the respective internal services.
> +              '';
> +            };


> The secret needs to be the same as in the Nextcloud instance(s), as configured at the Talk sbettings page:
> https://private-user-images.githubusercontent.com/4532582/520533118-84b61b3c-ec69-4d9d-bd48-f57c936fdce9.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NjQ1NDA5NTIsIm5iZiI6MTc2NDU0MDY1MiwicGF0aCI6Ii80NTMyNTgyLzUyMDUzMzExOC04NGI2MWIzYy1lYzY5LTRkOWQtYmQ0OC1mNTdjOTM2ZmRjZTkucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI1MTEzMCUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNTExMzBUMjIxMDUyWiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9MGFlYzEwNWUyZDZmOGY5ODIxNTIxYjY2MmQyOTdhNGFjNDBhN2NkYWI1MjE5ZDRiOTlhMWI4ZTdkYTk1ZmNlMyZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QifQ.KO9UmGdpt2vOwJmGolGUOLsFFMCCBGW2CzO3n4xrU2E

I thought it would be something else because there's `backends.nextcloud.secretFile` too?
