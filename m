From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: enable xwidgets support on Darwin
Date: Sun, 24 Aug 2025 22:02:47 +0000
Message-ID: <434941.rc2296827650@nixpkgs.nixlore.dev>
In-Reply-To: <434941.patch.f4acd158d7d2@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev> <434941.patch.f4acd158d7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941#discussion_r2296827650
X-GitHub-Login: kfiz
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

@alanpearce Why are we switching this on by default on darwin? If we just want to enable it for the gui versions then the previous condition on line 100 should be ok.
