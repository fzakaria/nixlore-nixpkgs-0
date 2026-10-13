From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Tue, 13 Oct 2026 16:01:27 +0000
Message-ID: <544993.rc4260994266@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc4119573127@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc4119573127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4260994266
X-GitHub-Login: Zimmi48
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

> This [commit](https://github.com/NixOS/nixpkgs/pull/544993/commits/941b4ab094f274a28ced3a3f4a48e0ebc127a0e5) implements this but then, the `master` CI are not run for `rocqide` nor `rocqide-server` now :(
> 
> `nix-shell --arg do-nothing true --run "genNixActions"` on the `coq-nix-toolbox` did not add CIs for `master`.

Would it solve the issue to just add some explicit overrides for `rocqide` and `rocqide-server` [here](https://github.com/rocq-community/coq-nix-toolbox/blob/35ce11f72aadb0a2ad884d146673ba1fd70ead47/.nix/fallback-config.nix#L37-L44)?

> If that's fine, I guess I have no more things to change to do in this PR!

Does it mean that the PR is ready to merge then?
