From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openlinkhub: init
Date: Sun, 05 Oct 2025 15:39:39 +0000
Message-ID: <447973.rc2404539578@nixpkgs.nixlore.dev>
In-Reply-To: <447973.patch.c03d52ef9950@nixpkgs.nixlore.dev>
References: <447973@nixpkgs.nixlore.dev> <447973.patch.c03d52ef9950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447973#discussion_r2404539578
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openlinkhub.nix b/nixos/modules/programs/openlinkhub.nix
> @@ -0,0 +1,52 @@
> [...]
> +    users.groups.openlinkhub = { };
> +
> +    systemd.services.OpenLinkHub = {
> +      description = "Open source interface for iCUE LINK System Hub, Corsair AIOs and Hubs";
> +      after = [ "sleep.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        for dir in database static web; do

Do all of these three need write permission? Or do they just need to be present in the current working directory? Would it work to set `cwd` to the nix package location, or maybe bindmounting the dirs over `/var/lib/openlinkhub`? If they *do* need write permission, it would be nice with a comment declaring that is actually the case (it's quite counterintuitive given the `static` and `web` dirnames).
