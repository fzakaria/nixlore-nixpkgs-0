From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sun, 18 Oct 2026 01:11:00 +0000
Message-ID: <563175.rc4305227910@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4303316921@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4303316921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4305227910
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -242,6 +293,9 @@ runCommand (lib.appendToName "with-packages" emacs).name
>          --subst-var-by bash ${runtimeShell} \
>          --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
>          --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp" \
> +        --subst-var-by wrapperSiteData "$deps/share" \

IIRC site means "this computer", so I kept it for "this computer data" for consistency with the other vars, but i agree that wrapperXdgDataDir is more clear, I will also make an extra commit for renaming wrapperSiteLispNative as well
