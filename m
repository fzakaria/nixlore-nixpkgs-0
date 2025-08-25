From: "tani" <tani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: enable xwidgets support on Darwin
Date: Mon, 25 Aug 2025 09:11:08 +0000
Message-ID: <434941.rc2297549014@nixpkgs.nixlore.dev>
In-Reply-To: <434941.rc2296827650@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev> <434941.rc2296827650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941#discussion_r2297549014
X-GitHub-Login: tani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -96,10 +96,11 @@
> [...]
>    withXwidgets ?
> -    !stdenv.hostPlatform.isDarwin
> -    && !noGui
> -    && (withGTK3 || withPgtk)
> -    && (lib.versionOlder version "30"), # XXX: upstream bug 66068 precludes newer versions of webkit2gtk (https://lists.gnu.org/archive/html/bug-gnu-emacs/2024-09/msg00695.html)
> +    !noGui
> +    && (withGTK3 || withPgtk || withNS || variant == "macport")
> +    && (stdenv.hostPlatform.isDarwin || lib.versionOlder version "30"),

Thanks @alanpearce

For @kfiz, I just follow the previous convention that is the combination of `!noGui` and the gui-framework. However, I agree with you that `(withGTK3 || withPgtk || withNS || variant == "macport")` is enough.

The condition is
- emacs should be built with one of the following
  - GTK3
  - Pgtk
  - NS
  - Cocoa
- emacs should also be built with one of the following
  - webkitgtk (for linux but not emacs 30 or later)
  - webkit in Apple SDK

emacs-nox for example, is built for Darwin but not with Gui. So, the condition is correct.
