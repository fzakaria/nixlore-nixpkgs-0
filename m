From: "42LoCo42" <42LoCo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bloodhound-ce: init at 8.3.1
Date: Sat, 22 Nov 2025 09:21:13 +0000
Message-ID: <461387.rc2552716701@nixpkgs.nixlore.dev>
In-Reply-To: <461387.rc2552045214@nixpkgs.nixlore.dev>
References: <461387@nixpkgs.nixlore.dev> <461387.rc2552045214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461387#discussion_r2552716701
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloodhound-ce/package.nix b/pkgs/by-name/bl/bloodhound-ce/package.nix
> @@ -0,0 +1,227 @@
> [...]
> +      "yarn-workspaces.json"
> +      "yarn.lock"
> +    ];
> +
> +    patches = [
> +      # cmd/ui/package.json includes "git@github.com:BloodHoundAD/dagre.git"
> +      # which is fetched using SSH, and that doesn't work in the Nix sandbox
> +      # so we just replace it with a standard HTTPS URL

> Even if we would provide ssh, then we would still need to authenticate.

That's what I meant with "doesn't work", but yeah I could've worded that better.

> Please try to convince upstream to switch to https git cloning.

See https://github.com/SpecterOps/BloodHound/issues/2096 & https://github.com/SpecterOps/BloodHound/pull/2097.

Can we still merge this PR in its current state? If upstream even accepts a change like this (which imo is only really relevant for Nix and thus fits https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#vendoring-patches), it'll still take a while for a new stable release to include the change.
