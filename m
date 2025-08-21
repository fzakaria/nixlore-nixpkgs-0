From: "tani" <tani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: enable xwidgets support on Darwin
Date: Thu, 21 Aug 2025 12:22:33 +0000
Message-ID: <434941.rc2290889993@nixpkgs.nixlore.dev>
In-Reply-To: <434941.rc2289718954@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev> <434941.rc2289718954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941#discussion_r2290889993
X-GitHub-Login: tani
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

Thank you! I have updated it.
