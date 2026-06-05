From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 20:41:14 +0000
Message-ID: <528448.rc3365273230@nixpkgs.nixlore.dev>
In-Reply-To: <528448.rc3364776379@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.rc3364776379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3365273230
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -74,7 +74,7 @@ let
>          '';
>          changelog =
>            {
> -            "mainline" = "https://www.gnu.org/savannah-checkouts/gnu/emacs/news/NEWS.${version}";
> +            "mainline" = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/tree/etc/NEWS?h=${rev}";

If I’m reading this correctly, the `rev` attribute already contains the `emacs-` prefix, so adding it here would be redundant, albeit cool (double Emacs all the way!):

`emacs31.rev = "emacs-31.0.90";`
`emacs30.rev = "emacs-30.2";`

even:

`emacs30-macport.rev = "emacs-mac-30.2";`

Maybe you were thinking of `.version`?

`emacs31.version = "31.0.90";`
`emacs30.version = "30.2";`
