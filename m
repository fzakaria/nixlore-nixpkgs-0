From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: regenerate authorized_principals on startup
Date: Sun, 02 Aug 2026 08:40:51 +0000
Message-ID: <547487.rc3698433323@nixpkgs.nixlore.dev>
In-Reply-To: <547487.rc3696809364@nixpkgs.nixlore.dev>
References: <547487@nixpkgs.nixlore.dev> <547487.rc3696809364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547487#discussion_r3698433323
X-GitHub-Login: binarin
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

> the overly verbose (possibly AI generated) comments and commit messages.

I don't think I agree with you on the verbosity: the first commit message (which also went literally in the PR description) and comments  there were made by me, and at the exact level of verbosity I myself prefer to see during code review - backstory, decisions, tradeoffs, corroborating evidence if any.
