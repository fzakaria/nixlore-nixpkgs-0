From: "tani" <tani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: enable xwidgets support on Darwin
Date: Thu, 28 Aug 2025 05:11:06 +0000
Message-ID: <434941.rc2306188078@nixpkgs.nixlore.dev>
In-Reply-To: <434941.rc2296827650@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev> <434941.rc2296827650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941#discussion_r2306188078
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

You need it because while Apple can build Emacs 30 and 31 with WebKit without issue, Linux can't run it with Emacs 30 or higher. This conditional statement is therefore necessary to allow Emacs 30 to run with WebKit on Darwin.
