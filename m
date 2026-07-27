From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: refactor withPackages test and add more tests
Date: Mon, 27 Jul 2026 10:23:16 +0000
Message-ID: <544747.rc3656273357@nixpkgs.nixlore.dev>
In-Reply-To: <544747.patch.1ff7813af2a5@nixpkgs.nixlore.dev>
References: <544747@nixpkgs.nixlore.dev> <544747.patch.1ff7813af2a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544747#discussion_r3656273357
X-GitHub-Login: panchoh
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

Nit:

```suggestion
    HOME=$PWD
```
No need to add quotes here[^1].
[^1]: https://www.gnu.org/software/bash/manual/bash.html#Shell-Parameters-1, “Word splitting and filename expansion are not performed.”
