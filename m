From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sun, 18 Oct 2026 00:55:04 +0000
Message-ID: <563175.rc4305190087@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4303324767@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4303324767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4305190087
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -42,191 +43,241 @@ let
> [...]
> +        ;; Do not propagate the wrapper's fontconfig configuration to
> +        ;; subprocesses, including other Emacs instances.
> +        (let ((wrapper-fontconfig-file (getenv "emacsWithPackages_fontconfigFile")))
> +          (when wrapper-fontconfig-file
> +            (when (equal (getenv "FONTCONFIG_FILE")
> +                         wrapper-fontconfig-file)
> +              (setenv "FONTCONFIG_FILE" nil))
> +            (setenv "emacsWithPackages_fontconfigFile" nil)))

I believe it can also be used for XDG_DATA_DIRS, I've taken your suggestion of not distinguishing if it was set or not and used it, and seems to work
