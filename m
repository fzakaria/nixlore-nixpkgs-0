From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Sat, 02 Aug 2025 15:11:04 +0000
Message-ID: <426875.rc2249276712@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2249276712
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,948 @@
> [...]
> +          after = [ "network-online.target" ];
> +          wants = [ "network-online.target" ];
> +          path = lib.mkForce [ ];
> +          environment = {
> +            LC_ALL = "C";
> +            LANG = "C";
> +          };
> +          serviceConfig = {

@acuteaangle I'm a bit unsure if I'm understanding the `DynamicUser` thingy correctly:
So I just need to apply `DynamicUser = true`, right?
Should I give the `crowdsec-update-hub` also the `DynamicUser = true` option? I don't see why I sholdn't.
