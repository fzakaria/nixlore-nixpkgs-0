From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tpm2: small improvements
Date: Tue, 29 Sep 2026 20:02:57 +0000
Message-ID: <562338.rc4137767190@nixpkgs.nixlore.dev>
In-Reply-To: <562338.patch.f0ec194de1ac@nixpkgs.nixlore.dev>
References: <562338@nixpkgs.nixlore.dev> <562338.patch.f0ec194de1ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562338#discussion_r4137767190
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -400,9 +400,13 @@ in
> [...]
> +        # Use Z to adjust ownership recursively, as setgid causes new files to inherit group, but not user.
> +        # See also https://github.com/tpm2-software/tpm2-tss/issues/1816
>          systemd.tmpfiles.rules = [
> -          "d ${cfg.fapi.logDir} 2750 ${cfg.tssUser} ${cfg.tssGroup} -"
> -          "d ${cfg.fapi.systemDir} 2770 root ${cfg.tssGroup} -"
> +          "d ${cfg.fapi.systemDir} 2770 ${cfg.tssUser} ${cfg.tssGroup} - -"
> +          "Z ${cfg.fapi.systemDir} ~2770 ${cfg.tssUser} ${cfg.tssGroup} - -"
> +          "d ${cfg.fapi.logDir} 2770 ${cfg.tssUser} ${cfg.tssGroup} - -"

These permissions probably need careful analysis. Why do you think we should be adding group write permissions to the event log dir?
