From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: refactor withPackages test and add more tests
Date: Mon, 27 Jul 2026 18:52:04 +0000
Message-ID: <544747.rc3660033961@nixpkgs.nixlore.dev>
In-Reply-To: <544747.rc3656273357@nixpkgs.nixlore.dev>
References: <544747@nixpkgs.nixlore.dev> <544747.rc3656273357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544747#discussion_r3660033961
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
> @@ -33,6 +33,9 @@ runCommand "test-emacs-withPackages-wrapper"
>      };
>    }
>    ''
> +    # Give Emacs a HOME to emulate a real user environment.
> +    HOME="$PWD"

Good to know.  I guess that's way `shellcheck` has no complaint when $PWD is not quoted.

I am not good at writing bash scripts and I do not bother to remember how and what shell expansions are done in each case.  When writing shell scripts, I always quote things if possible and prefer single quote over double quote if possible.  So I'll mark it as resolved without any code change.
