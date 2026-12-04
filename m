From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: enable by default
Date: Fri, 04 Dec 2026 23:08:21 +0000
Message-ID: <477049.rc4807072688@nixpkgs.nixlore.dev>
In-Reply-To: <477049.rc3408556110@nixpkgs.nixlore.dev>
References: <477049@nixpkgs.nixlore.dev> <477049.rc3408556110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477049#discussion_r4807072688
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -273,6 +273,10 @@ in
>    ###### implementation
>  
>    config = lib.mkIf cfg.enable {
> +    warnings = lib.optional (
> +      config.networking.firewall.extraCommands != "" || config.networking.firewall.extraStopCommands != ""
> +    ) "ip_tables specific option set while ip_tables is blacklisted";
> +

Okay, removed [that commit](https://github.com/NixOS/nixpkgs/pull/477049/changes/6714c618d6cf248b52f332ae20482d93d571c246)

(that warning was [suggested earlier in this PR](https://github.com/NixOS/nixpkgs/pull/477049#issuecomment-4112739613); I didn't look into it enough)
