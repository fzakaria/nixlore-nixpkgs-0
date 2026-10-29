From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 29 Oct 2026 13:34:46 +0000
Message-ID: <552103.rc4412963776@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4412963776
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,205 @@
> [...]
> +        }
> +      ];
> +
> +      systemd.services.stalwart-provision = {
> +        description = "Stalwart Configuration Provisioning";
> +        wantedBy = [ "multi-user.target" ];
> +        partOf = [ "stalwart.service" ];
> +        after = [ "stalwart.service" ];

To prevent `stalwart-provision.service` from running without `stalwart.service` being available, add:
```
        bindsTo  = [ "stalwart.service" ];
```

See also: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-6497036269
