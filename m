From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: make headscale module compatible with headplane
Date: Sat, 20 Jun 2026 22:03:27 +0000
Message-ID: <533333.rc3447561969@nixpkgs.nixlore.dev>
In-Reply-To: <533333.rc3447543278@nixpkgs.nixlore.dev>
References: <533333@nixpkgs.nixlore.dev> <533333.rc3447543278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533333#discussion_r3447561969
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -657,6 +669,10 @@ in
>          assertion = with cfg.settings; dns.override_local_dns -> dns.nameservers.global != [ ];
>          message = "dns.nameservers.global must be set when overriding local DNS";
>        }
> +      {
> +        assertion = with cfg.settings; dns.extra_records_path != null && dns.extra_records != null;

oops, I wrote the complement of what I need to check. It should be:
`dns.extra_records_path == null || dns.extra_records == null`
