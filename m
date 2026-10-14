From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Wed, 14 Oct 2026 07:30:51 +0000
Message-ID: <544993.rc4267955375@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc4119573127@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc4119573127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4267955375
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +      || rocq-core.version == "dev"
> +    then
> +      {
> +        # Don't use a hash since we can't pin a particular commit if we choose
> +        # to build the upstream `master` branch of Rocq.
> +        version = "dev"; # Same behavior as in rocq-core
> +        src = (rocq-core.override { version = "master"; }).src;
> +      }

> Would it solve the issue to just add some explicit overrides for `rocqide` and `rocqide-server` [here](https://github.com/rocq-community/coq-nix-toolbox/blob/35ce11f72aadb0a2ad884d146673ba1fd70ead47/.nix/fallback-config.nix#L37-L44)?

If we ever want to do it, I agree it's the way it should be done
 
> Does it mean that the PR is ready to merge then?

My understanding is that yes, this is ready
