From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] requireFile: set `unfree` license by default
Date: Tue, 12 May 2026 18:12:01 +0000
Message-ID: <515536.c4433389311@nixpkgs.nixlore.dev>
In-Reply-To: <515536@nixpkgs.nixlore.dev>
References: <515536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515536#issuecomment-4433389311
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right! I found an example: aqbanking (sets `meta.hydraPlatforms = [ ];`), which doesn't have corresponding build jobs on Hydra, and gnucash (depends on aqbanking, doesn't set `meta.hydraPlatforms = [ ];`), which does have corresponding build jobs on Hydra.

How about we do the following then:

- Still set `meta.hydraPlatforms = [ ];` for `requireFile` as that's a marginal albeit mostly (?) ineffective improvement.
- Revert unsetting `meta.hydraPlatforms = [ ];` for houdini and rcu to prevent the `requireFile` derivations they depend on from getting built.
- Set `meta.hydraPlatforms = [ ];` specifically for sm64baserom to prevent https://hydra.nixos.org/build/327183659.
- Document the effect of `meta.hydraPlatforms` on reverse dependencies.

I pushed an update to the PR to reflect these changes. Let me know what you think.
