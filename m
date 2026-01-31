From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/{act,gitea-actions}-runner: refactor, nixos/forgejo-runner: init
Date: Sat, 31 Jan 2026 18:53:38 +0000
Message-ID: <485596.rc2749858559@nixpkgs.nixlore.dev>
In-Reply-To: <485596.rc2749672048@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev> <485596.rc2749672048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596#discussion_r2749858559
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/act-runner/generic.nix b/nixos/modules/services/continuous-integration/act-runner/generic.nix
> @@ -0,0 +1,315 @@
> [...]
> +                  [
> +                    coreutils
> +                  ]
> +                  ++ optionals wantsHost instance.hostPackages;
> +                serviceConfig = {
> +                  DynamicUser = true;
> +                  User = "${name}-runner";
> +                  StateDirectory = "${name}-runner";

I think the most impactful change will be losing the cache directory, since those can be large and are also used extensively in many folks' CI setups. So it will both duplicate the directory and will make folks' CI pipelines take longer, at least temporarily.

Therefore I would not want this PR backported, along with the concerns that emily mentioned below.
