From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pam: switch to lastlog2
Date: Sun, 10 Aug 2025 14:35:52 +0000
Message-ID: <429203.rc2265312365@nixpkgs.nixlore.dev>
In-Reply-To: <429203.patch.d30eeb3ef4fe@nixpkgs.nixlore.dev>
References: <429203@nixpkgs.nixlore.dev> <429203.patch.d30eeb3ef4fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429203#discussion_r2265312365
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2311,6 +2311,12 @@ in
> [...]
>      environment.etc = lib.mapAttrs' makePAMService enabledServices;
>  
> +    systemd = lib.optionalAttrs config.security.pam.services.login.updateWtmp {
> +      tmpfiles.packages = [ pkgs.util-linux.lastlog ]; # /lib/tmpfiles.d/lastlog2-tmpfiles.conf
> +      services.lastlog2-import.enable = true;
> +      packages = [ pkgs.util-linux.lastlog ]; # lib/systemd/system/lastlog2-import.service
> +    };
> +

I had marked this PR to review more closely, but I see it was merged before I got the chance.

As [noted](https://github.com/NixOS/nixpkgs/pull/282337#discussion_r1460447288) on the previous attempt, this shouldn't privilege the `login` service here, but should instead check the `updateWtmp` option on all PAM services. You can use the `enabledServices` attrset for this.
