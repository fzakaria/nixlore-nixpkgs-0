From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Add extra required features
Date: Mon, 20 Apr 2026 16:56:33 +0000
Message-ID: <511413.rc3112329725@nixpkgs.nixlore.dev>
In-Reply-To: <511413.rc3108252527@nixpkgs.nixlore.dev>
References: <511413@nixpkgs.nixlore.dev> <511413.rc3108252527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511413#discussion_r3112329725
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -28,9 +29,62 @@ let
>      */
>      f:
>      lib.mkOverride (opt.highestPrio - 1) (f opt.value);
> +
> +  requiredFeaturesModuleType = {
> +    freeformType = types.attrsOf types.bool;
> +    options = {
> +      devnet = mkOption {

As far as I can tell this isn't blocking VLan functionality (that's something I would've noticed since I missed the `--sandbox-paths` instruction in early passes of the review of the nspawn PR ;-) ), so I'm fine with a follow-up PR as well.

Thanks a lot for pointing out these issues @jfly!
