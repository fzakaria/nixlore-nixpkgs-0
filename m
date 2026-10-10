From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/ovn: init module
Date: Sat, 10 Oct 2026 17:57:32 +0000
Message-ID: <566699.rc4238641109@nixpkgs.nixlore.dev>
In-Reply-To: <566699.rc4188986280@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev> <566699.rc4188986280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699#discussion_r4238641109
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ovn.nix b/nixos/modules/virtualisation/ovn.nix
> @@ -0,0 +1,674 @@
> [...]
> +      description = "OVN ${name} database";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      path = [ config.virtualisation.vswitch.package ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = true;

This will require a patch to `ovn-ctl` to opt out of their own monitor behavior - they handle restarts themselves right now. I will take a look if we can craft something upstream-able.
