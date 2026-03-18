From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: fix ignorePatterns error
Date: Wed, 18 Mar 2026 12:26:13 +0000
Message-ID: <496885.rc2953098522@nixpkgs.nixlore.dev>
In-Reply-To: <496885.patch.62e64cd2b669@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev> <496885.patch.62e64cd2b669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885#discussion_r2953098522
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
> @@ -153,12 +160,21 @@ let
> [...]
> +      lib.escapeShellArg (
> +        builtins.toJSON {
> +          id = (builtins.elemAt IDsToDelete 2).id;
> +          path = "/var/lib/syncthing/Delete\ Me";
> +        }
> +      )
> +    } \
> +        -X POST 127.0.0.1:8384/rest/config/folders

While at it, let's generate these 3 commands with Nix, instead of copy pasting!
