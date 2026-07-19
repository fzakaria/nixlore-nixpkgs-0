From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/services: fix reload/readiness bugs and add compliance coverage
Date: Sun, 19 Jul 2026 18:43:12 +0000
Message-ID: <540857.rc3611134159@nixpkgs.nixlore.dev>
In-Reply-To: <540857.rc3586695360@nixpkgs.nixlore.dev>
References: <540857@nixpkgs.nixlore.dev> <540857.rc3586695360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540857#discussion_r3611134159
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -72,15 +73,22 @@ in
> [...]
> -          "systemd"
> -          "s6"
> -        ]
> -      );
> -
> -      default = [ ];
> -      apply = v: lib.unique v;
> +      type = types.submodule {

I don't think socket activation is a readiness notification protocol. For that to be true, the service manager would need to create a fake stream or message and wait for it to be handled. That would cause confusing logs that I've never seen (nor have I seen logic that would hide that mess).
`AppReadiness` sounds plausible, and I don't think the new un-commented ones have any?
