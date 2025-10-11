From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 11 Oct 2025 09:29:57 +0000
Message-ID: <450864.rc2422683557@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2422683557
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -19,6 +18,7 @@
>      - There is limited mention capacity in a single post, so this should be reserved for critical components
>        or larger ecosystems within nixpkgs.
>    - `github` will ping the specified GitHub team as well
> +  - `syncGitHub` is true by default and has the effect that if `github` is set, the corresponding GitHub teams members, name and description will be used instead of `members`, `shortName` and `scope`, in which case those fields can't be set.

What's the idea of this field? Can we not do this based on whether `github` is set or not?

Aka - why is there a possible state that has `github` set, but does not sync the member list, which can lead to these being out of date?
