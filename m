From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/forgejo: remove gitea-actions-runner compatibility test
Date: Thu, 15 Oct 2026 21:31:19 +0000
Message-ID: <574596.rc4288489565@nixpkgs.nixlore.dev>
In-Reply-To: <574596.rc4288381528@nixpkgs.nixlore.dev>
References: <574596@nixpkgs.nixlore.dev> <574596.rc4288381528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574596#discussion_r4288489565
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -193,6 +193,13 @@ in
>        }
>      ];
>  
> +    warnings = lib.optionals (lib.getName cfg.package == "forgejo-runner") [

If they're going to override this entire thing https://github.com/NixOS/nixpkgs/blob/55bfb4d7437bd4e09ab7cba58a43bd68eb310044/nixos/modules/services/continuous-integration/gitea-actions-runner.nix#L263 then they could override ExecStart too and unset package so it goes back to the default.

The module change is a runtime breaking change. So anybody who upgrades past #559010 which was merged over a month ago, already ran into things failing at runtime.

For anybody else upgrading from 26.05, I would rather us *fail* at eval time completely so they can address it then. Warnings are easy to miss or ignore, and I would want users who jump from 26.05->26.11 to fail outright.

If we don't support it, let's not support bad workarounds.
