From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Thu, 24 Sep 2026 19:22:09 +0000
Message-ID: <563175.rc4097558398@nixpkgs.nixlore.dev>
In-Reply-To: <563175.r5308965946@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.r5308965946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4097558398
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
> @@ -178,6 +186,10 @@ This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'
>    with-packages-unwrapped-site-start-is-loaded-quietly
>    with-packages-no-jit-native-comp)
>  
> +(define-with-packages-non-batch-ert-test
> +  with-packages-fonts-of-requested-packages-are-available
> +  (if (eq system-type 'darwin) :failed :passed))

We should skip this test for `emacs-nox` which cannot create graphical frames.

Something like this should do (probably there are better ways):

```elisp
(skip-when (string-search "--without-x " system-configuration-options))
```
