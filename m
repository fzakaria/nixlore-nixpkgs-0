From: "amusingimpala75" <amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: enable xwidgets support on Darwin
Date: Thu, 21 Aug 2025 02:38:04 +0000
Message-ID: <434941.rc2289718954@nixpkgs.nixlore.dev>
In-Reply-To: <434941.patch.f4acd158d7d2@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev> <434941.patch.f4acd158d7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941#discussion_r2289718954
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -96,10 +96,9 @@
>    withX ? !(stdenv.hostPlatform.isDarwin || noGui || withPgtk),
>    withXinput2 ? withX,
>    withXwidgets ?
> -    !stdenv.hostPlatform.isDarwin
> -    && !noGui
> -    && (withGTK3 || withPgtk)
> -    && (lib.versionOlder version "30"), # XXX: upstream bug 66068 precludes newer versions of webkit2gtk (https://lists.gnu.org/archive/html/bug-gnu-emacs/2024-09/msg00695.html)
> +    !noGui && (withGTK3 || withPgtk) && (stdenv.hostPlatform.isDarwin || lib.versionOlder version "30"),

why not something like
```nix
!noGui && (withNS || ((withGTK3 || withPgtk) && (lib.versionOlder version "30"))),
```

As the PR currently stands, `withXwidgets` is still defaulted to false on Darwin since the `NS` port uses neither `GTK3` or `Pgtk`, so I think you would rather want to take the old `GTK3`, `Pgtk`, and `lib.version` check and wrap that in parentheses and have an `or` alternate for `NS`.

And then you probably want to change the assertion on L132 as that is also currently failing
