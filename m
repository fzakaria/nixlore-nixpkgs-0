From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/services: fix reload/readiness bugs and add compliance coverage
Date: Fri, 17 Jul 2026 17:41:41 +0000
Message-ID: <540857.rc3605066051@nixpkgs.nixlore.dev>
In-Reply-To: <540857.rc3586695360@nixpkgs.nixlore.dev>
References: <540857@nixpkgs.nixlore.dev> <540857.rc3586695360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540857#discussion_r3605066051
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

Putting a submodule right into an option tree is semantically nearly identical to just declaring the submodule's options right in the option tree, e.g. here that would result in `notificationProtocol.systemd = mkOption ...;`.

Differences:
- *Nearly* identical because `config` looks the same, but `options` is different. Introspecting the submodule's options needs to go through `valueMeta`.
- A submodule can have a `freeformType`, `imports` and that kind of thing.

Usually it doesn't matter, but technically these submodule-introduction/elimination refactors are breaking changes.

In this case I would actually argue to keep it as submodule so that we can introduce `freeformType` without breakage, if we need that in the future.
