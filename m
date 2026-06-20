From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: make headscale module compatible with headplane
Date: Sat, 20 Jun 2026 21:45:02 +0000
Message-ID: <533333.rc3447543278@nixpkgs.nixlore.dev>
In-Reply-To: <533333.patch.c39955ec2ee3@nixpkgs.nixlore.dev>
References: <533333@nixpkgs.nixlore.dev> <533333.patch.c39955ec2ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533333#discussion_r3447543278
X-GitHub-Login: SuperSandro2000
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

```suggestion
        assertion = with cfg.settings; dns.extra_records_path != null -> dns.extra_records != null;
```

Without this the assertion triggered for me when just cherry-picking this commit without using extra_recors_path.
