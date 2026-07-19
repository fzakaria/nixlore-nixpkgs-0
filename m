From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/services: fix reload/readiness bugs and add compliance coverage
Date: Sun, 19 Jul 2026 18:40:34 +0000
Message-ID: <540857.rc3611129198@nixpkgs.nixlore.dev>
In-Reply-To: <540857.rc3586695360@nixpkgs.nixlore.dev>
References: <540857@nixpkgs.nixlore.dev> <540857.rc3586695360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540857#discussion_r3611129198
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

This kind of generalization makes it hard to do non-general things like improving the docs for one of the values that's somehow special.
I'd call this premature abstraction, and it doesn't really make it substantially easier. You'd have to dig deeper instead of follow the "Declared by" link in the docs. I think that offsets the few keystrokes saved.
