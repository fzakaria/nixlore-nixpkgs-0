From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs/wrapper: fix compatibility with older versions
Date: Mon, 02 Nov 2026 17:26:29 +0000
Message-ID: <581915.rc4445534126@nixpkgs.nixlore.dev>
In-Reply-To: <581915.rc4445208816@nixpkgs.nixlore.dev>
References: <581915@nixpkgs.nixlore.dev> <581915.rc4445208816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581915#discussion_r4445534126
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -168,19 +168,25 @@ let
>            (add-to-list 'treesit-extra-load-path "$out/lib/")
>          ''}
>  
> +        ;; Explicitly require string-join which is not autoloaded in older Emacs
> +        ;; versions.
> +        (require 'subr-x)

Fine. I've inlined `string-join` which is used only once in this wrapper.
