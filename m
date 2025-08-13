From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pam: enable lastlog2 import service if any pam service uses lastlog
Date: Wed, 13 Aug 2025 07:14:34 +0000
Message-ID: <432567.rc2272297566@nixpkgs.nixlore.dev>
In-Reply-To: <432567.rc2271691001@nixpkgs.nixlore.dev>
References: <432567@nixpkgs.nixlore.dev> <432567.rc2271691001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432567#discussion_r2272297566
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2311,11 +2311,14 @@ in
> [...]
> -    systemd = lib.optionalAttrs config.security.pam.services.login.updateWtmp {
> -      tmpfiles.packages = [ pkgs.util-linux.lastlog ]; # /lib/tmpfiles.d/lastlog2-tmpfiles.conf
> -      services.lastlog2-import.enable = true;
> -      packages = [ pkgs.util-linux.lastlog ]; # lib/systemd/system/lastlog2-import.service
> -    };
> +    systemd =
> +      lib.optionalAttrs
> +        (lib.any (service: service.updateWtmp) (lib.attrValues config.security.pam.services))

I am not sure i agree. the lastlog importer service is gated behind the old lastlog db existing via a systemd condition. I did even consider just enabling the service unconditionally. Arguably, if someone has an old lastlog db but currently no pam service that updates lastlog, they might still want to be able to read that old db using the new tools, which requires the import. And having the impoorter around doesn't really hurt anything, because if there is nothing to import it just won't do anything.

That said, maybe this scenario is a bit niche, so i am willing to switch to `enabledServices`. I assume your point is to make the installed services as minimal as possible, in which case you do have a point.

Sorry for the mess, i now realize https://github.com/NixOS/nixpkgs/pull/429203 should have been split into two PRs: the util-linux output split and the PAM changes, with the pam changes waiting for a proper thorough review. If i had to do this again i'd do it differently.
