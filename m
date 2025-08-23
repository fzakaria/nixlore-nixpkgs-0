From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Sat, 23 Aug 2025 18:00:05 +0000
Message-ID: <436020.rc2296245354@nixpkgs.nixlore.dev>
In-Reply-To: <436020.rc2296231463@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev> <436020.rc2296231463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#discussion_r2296245354
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -247,11 +249,6 @@ mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      makeWrapper
>      pkg-config
> -  ]
> -  ++ lib.optionals (variant == "macport") [
> -    texinfo
> -  ]

It was done in conjunction with removing the `srcRepo` argument since without it it would look like this:

```nix
  nativeBuildInputs = [
    makeWrapper
    pkg-config
    autoreconfHook
    texinfo
  ] ++  lib.optionals (variant == "macport") [
    texinfo
  ]
```

I categorized this under "adjust build" but I can change it like this to make the diff clearer.

```nix
  nativeBuildInputs = [
    makeWrapper
    pkg-config
    autoreconfHook
    texinfo
  ]
  ++ lib.optionals (variant == "macport") [
  ]
  ++ lib.optionals (withPgtk || withX && (withGTK3 || withXwidgets)) [ wrapGAppsHook3 ];
```
