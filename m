From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: regenerate authorized_principals on startup
Date: Sat, 01 Aug 2026 22:31:32 +0000
Message-ID: <547487.rc3696809364@nixpkgs.nixlore.dev>
In-Reply-To: <547487.patch.1d8eea885d71@nixpkgs.nixlore.dev>
References: <547487@nixpkgs.nixlore.dev> <547487.patch.1d8eea885d71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547487#discussion_r3696809364
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -560,6 +560,18 @@ in
> [...]
> +      # Regenerate authorized_keys & authorized_principals on startup
> +      # because the forgejo binary path (in nix store) is embedded in
> +      # both files and changes on every package update.
> +      "cron.resync_all_sshkeys" = {
> +        ENABLED = mkDefault true;
> +        RUN_AT_START = mkDefault true;
> +      };
> +      "cron.resync_all_sshprincipals" = {

I can't find this cron job documented in the Forgejo Documentation, but I do see it in the source code, not sure if that is an oversight.
