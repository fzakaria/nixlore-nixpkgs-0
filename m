From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sqm: Add smart queue management scripts
Date: Sun, 05 Oct 2025 12:45:17 +0000
Message-ID: <438127.rc2404467858@nixpkgs.nixlore.dev>
In-Reply-To: <438127.patch.d5a3bd3d7f27@nixpkgs.nixlore.dev>
References: <438127@nixpkgs.nixlore.dev> <438127.patch.d5a3bd3d7f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438127#discussion_r2404467858
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sqm.nix b/nixos/modules/services/networking/sqm.nix
> @@ -0,0 +1,213 @@
> [...]
> +              SQM_CHECK_QDISCS = "fq_codel codel pie sfq cake";
> +              SQM_SYSLOG = "0";
> +            }
> +            // cfg.settings
> +            // cfg.interfaces.${interface}.settings
> +            // {
> +              UPLINK = builtins.toString cfg.interfaces.${interface}.uplinkKbps;
> +              DOWNLINK = builtins.toString cfg.interfaces.${interface}.downlinkKbps;

```suggestion
              UPLINK = toString cfg.interfaces.${interface}.uplinkKbps;
              DOWNLINK = toString cfg.interfaces.${interface}.downlinkKbps;
```
