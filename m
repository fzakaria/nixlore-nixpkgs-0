From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/services: fix reload/readiness bugs and add compliance coverage
Date: Wed, 15 Jul 2026 11:06:41 +0000
Message-ID: <540857.rc3586695360@nixpkgs.nixlore.dev>
In-Reply-To: <540857.patch.ae9994806ca9@nixpkgs.nixlore.dev>
References: <540857@nixpkgs.nixlore.dev> <540857.patch.ae9994806ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540857#discussion_r3586695360
X-GitHub-Login: aanderse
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

do we gain anything from keeping this a submodule? just seems like an extra evaluation to me... we have the opportunity to drop that here
