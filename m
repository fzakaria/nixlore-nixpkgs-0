From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/README: add github-script policy
Date: Wed, 22 Oct 2025 07:28:52 +0000
Message-ID: <453985.rc2450696942@nixpkgs.nixlore.dev>
In-Reply-To: <453985.rc2450067266@nixpkgs.nixlore.dev>
References: <453985@nixpkgs.nixlore.dev> <453985.rc2450067266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453985#discussion_r2450696942
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md
> @@ -10,6 +10,14 @@ In order to ensure that the needed packages are generally available without buil
> [...]
>  
> +## GitHub specific code
> +
> +Some of the code is specific to GitHub.
> +This code is currently spread out over multiple places and written in both Bash and JavaScript.
> +The goal is to eventually have all GitHub specific code in `ci/github-script` and written in JavaScript via `actions/github-script`.
> +A lot of code has already been migrated, but some Bash code still remains.
> +New code must not be introduced as Bash, but as JavaScript instead.

The way I look at this is: This is `ci/README.md`, not `.github/workflows/README.md`.

Once something is complex enough to not be run directly in the workflow file, it's moved to the CI support folder. Then this policy applies.

That still leaves us with both options for stuff that is directly in the workflow files, in theory. Personally, I'd still set the bar for "this should be in github-script, not Bash" lower than "this should be in `ci/`, not in the workflow file", but it might be hard to put that into a precisely policy.
