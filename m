From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 11 Oct 2025 09:33:02 +0000
Message-ID: <450864.rc2422685944@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2422685944
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -399,31 +325,21 @@ with lib.maintainers;
> [...]
>    feature-freeze-everyone-else = {
>      members = [ ];
> +    syncGitHub = false;
>      github = "nixpkgs-committers";
>      scope = "Dummy team for the #everyone else' section during feture freezes, not to be used as package maintainers!";
>      shortName = "Everyone else";
>      enableFeatureFreezePing = true;
>    };

I think your main motivation for `syncGitHub` might be this.

If we take the transparency argument for non-org-members, it would actually be great to show who is currently a committer.

Although... my gut feeling tells me that maybe we should just remove this team entirely and hardcode `nixpkgs-committers` in the feature freeze script instead. It seems wrong to have such a hack here.
