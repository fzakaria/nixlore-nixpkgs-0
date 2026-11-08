From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/isponsorblocktv: init module
Date: Sun, 08 Nov 2026 22:56:39 +0000
Message-ID: <543034.rc4508153032@nixpkgs.nixlore.dev>
In-Reply-To: <543034.rc4507558252@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev> <543034.rc4507558252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034#discussion_r4508153032
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/isponsorblocktv.nix b/nixos/modules/services/networking/isponsorblocktv.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      unitConfig.ConditionPathExists = "/var/lib/isponsorblocktv/config.json";
> +
> +      serviceConfig = {

Yep, I believe the issue I am seeing has nothing to do with this module but it is due to https://github.com/dmunozv04/iSponsorBlockTV/pull/519
