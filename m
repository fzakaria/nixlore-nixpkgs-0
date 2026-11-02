From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs/wrapper: fix compatibility with older versions
Date: Mon, 02 Nov 2026 16:57:52 +0000
Message-ID: <581915.rc4445221414@nixpkgs.nixlore.dev>
In-Reply-To: <581915.patch.c5def0347f88@nixpkgs.nixlore.dev>
References: <581915@nixpkgs.nixlore.dev> <581915.patch.c5def0347f88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581915#discussion_r4445221414
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -168,19 +168,25 @@ let
> [...]
> -                     (let* ((env-path-list (split-string env-path path-separator))
> -                            (restored-env-path-list (remove wrapper-dir env-path-list)))
> -                       (setenv path-env-var
> -                               (when restored-env-path-list
> -                                 (string-join restored-env-path-list
> -                                              path-separator)))))))))
> +                 (let ((wrapper-dir (getenv wrapper-dir-env-var)))
> +                   (when wrapper-dir

Could you add a comment showing why `when-let*` is not used?  Otherwise, I am afraid this will be refactored into `when-let*` again in the future.
