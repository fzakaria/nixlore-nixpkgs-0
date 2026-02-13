From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] applyPatches: to extendMkDerivation, fix meta.position [v2]
Date: Fri, 13 Feb 2026 19:11:22 +0000
Message-ID: <489874.rc2805690549@nixpkgs.nixlore.dev>
In-Reply-To: <489874.patch.d845e9274c0a@nixpkgs.nixlore.dev>
References: <489874@nixpkgs.nixlore.dev> <489874.patch.d845e9274c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489874#discussion_r2805690549
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -1019,76 +1019,73 @@ rec {
> [...]
> -            src
> -            patches
> -            prePatch
> -            postPatch
> -            ;
> -          preferLocalBuild = true;
> -          allowSubstitutes = false;
> -          phases = "unpackPhase patchPhase installPhase";

I know that we're "deprecating" phases, but I'm a little leery of this switch given the previous revert. We could keep this and still move to `extendMkDerivation`, right?
