From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: refactor withPackages test and add more tests
Date: Thu, 23 Jul 2026 02:29:12 +0000
Message-ID: <544747.rc3635169209@nixpkgs.nixlore.dev>
In-Reply-To: <544747.patch.a1f4109bfc9d@nixpkgs.nixlore.dev>
References: <544747@nixpkgs.nixlore.dev> <544747.patch.a1f4109bfc9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544747#discussion_r3635169209
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test.nix
> @@ -31,5 +87,27 @@ runCommand "test-emacs-withPackages-wrapper"
>      # test that https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81105 is fixed or worked around
>      emacs --batch --eval='(progn (package-activate-all) (info "(magit)Top"))'
>  
> +    # launch a non-batch Emacs
> +    dtach -n ./non-batch-emacs emacs --no-window-system

This is inspired by `nix-doom-emacs-unstraightened`'s [test][1].  Thanks @marienz!


[1]: https://github.com/marienz/nix-doom-emacs-unstraightened/blob/1243945a16257b7237cf53528a6db7bfe6cd7049/checks.nix#L73-L79
