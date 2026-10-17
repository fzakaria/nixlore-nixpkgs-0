From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sat, 17 Oct 2026 16:20:20 +0000
Message-ID: <563175.rc4303440916@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.4d6c1a07a51c@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.4d6c1a07a51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4303440916
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
> @@ -170,6 +170,102 @@ Set this variable before running related tests.")
> [...]
> +                    (prin1-to-string
> +                     `(with-packages--check-xdg-data-dirs
> +                       ,original ,site-data)))))
> +              (ert-info ((buffer-string))
> +                (should (equal status 0))))))))))
> +
> +(ert-deftest with-packages-fontconfig-environment-is-cleaned ()
> +  "The wrapper's fontconfig environment must not reach subprocesses."

nonblocking

Could you follow existing style like "Test (that) ..."?  This suggestion applies to other `ert-deftest`s.
