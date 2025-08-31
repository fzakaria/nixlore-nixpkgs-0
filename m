From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.emacs-application-framework: use xdotool when available.
Date: Sun, 31 Aug 2025 01:07:09 +0000
Message-ID: <438289.rc2312166440@nixpkgs.nixlore.dev>
In-Reply-To: <438289.patch.0c50579dfcbf@nixpkgs.nixlore.dev>
References: <438289@nixpkgs.nixlore.dev> <438289.patch.0c50579dfcbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438289#discussion_r2312166440
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix
> @@ -46,7 +48,7 @@ let
>        git
>        nodejs
>        wmctrl
> -      xdotool
> +      (lib.optional useXdotool xdotool)

```
  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform xdotool) [
    xdotool
  ]
```

> We should have some function like "return true iff this package suports this platform".

We already have and that's `lib.meta.availableOn`.
