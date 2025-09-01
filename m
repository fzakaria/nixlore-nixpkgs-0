From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.emacs-application-framework: use xdotool when available.
Date: Mon, 01 Sep 2025 02:57:34 +0000
Message-ID: <438289.rc2312794218@nixpkgs.nixlore.dev>
In-Reply-To: <438289.patch.0c50579dfcbf@nixpkgs.nixlore.dev>
References: <438289@nixpkgs.nixlore.dev> <438289.patch.0c50579dfcbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438289#discussion_r2312794218
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix
> @@ -46,7 +47,8 @@ let
>        git
>        nodejs
>        wmctrl
> -      xdotool
> +      (lib.optionals (lib.meta.availableOn stdenv.hostPlatform xdotool)

One semantic error: `lib.optionals (..) [ xdotool ]` or `lib.optional (..) xdotool`.  Note the `s` in the function name.

One CI error: please format this file with `nixfmt`.

---

This is technically right.  But putting it one level higher would be easier to read.

```
  otherPackageLists = [
    (
      [
        git
        nodejs
        wmctrl
      ]
      ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform xdotool) xdotool
    )
  ]
  ++ appOtherDeps;
```
