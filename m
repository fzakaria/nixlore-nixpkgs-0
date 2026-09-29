From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tpm2: small improvements
Date: Tue, 29 Sep 2026 20:01:11 +0000
Message-ID: <562338.rc4137752171@nixpkgs.nixlore.dev>
In-Reply-To: <562338.patch.f0ec194de1ac@nixpkgs.nixlore.dev>
References: <562338@nixpkgs.nixlore.dev> <562338.patch.f0ec194de1ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562338#discussion_r4137752171
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -400,9 +400,13 @@ in
> [...]
>        {
>          environment.etc."tpm2-tss/fapi-config.json".source = fapiConfig;
> +        # Use Z to adjust ownership recursively, as setgid causes new files to inherit group, but not user.
> +        # See also https://github.com/tpm2-software/tpm2-tss/issues/1816
>          systemd.tmpfiles.rules = [
> -          "d ${cfg.fapi.logDir} 2750 ${cfg.tssUser} ${cfg.tssGroup} -"
> -          "d ${cfg.fapi.systemDir} 2770 root ${cfg.tssGroup} -"
> +          "d ${cfg.fapi.systemDir} 2770 ${cfg.tssUser} ${cfg.tssGroup} - -"

You changed the owner of systemDir from root to tssUser. The purpose of tssUser is mainly to run the tabrmd service. It operates at a lower level than FAPI, and has no reason to access FAPI configuration files that I'm aware of.
