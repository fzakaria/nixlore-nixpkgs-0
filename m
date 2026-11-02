From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs/wrapper: fix compatibility with older versions
Date: Mon, 02 Nov 2026 17:24:37 +0000
Message-ID: <581915.rc4445513672@nixpkgs.nixlore.dev>
In-Reply-To: <581915.rc4445221414@nixpkgs.nixlore.dev>
References: <581915@nixpkgs.nixlore.dev> <581915.rc4445221414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581915#discussion_r4445513672
X-GitHub-Login: akirak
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

I see. I've added comments.
