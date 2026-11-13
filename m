From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: avoid rebuilding for extpack; fix VBoxVolInfo and VBoxDxVk
Date: Fri, 13 Nov 2026 14:47:06 +0000
Message-ID: <579213.rc4564705335@nixpkgs.nixlore.dev>
In-Reply-To: <579213.r5892948238@nixpkgs.nixlore.dev>
References: <579213@nixpkgs.nixlore.dev> <579213.r5892948238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579213#discussion_r4564705335
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -104,326 +107,381 @@ let
> [...]
> +      # instead of the one of the base build.  The patched tree reads this
> +      # variable unconditionally; it also lets the manager and extension pack
> +      # helper find the extension pack when one is installed.
> +      # The setuid wrappers in the NixOS module force this variable with --set;
> +      # these wrappers cover the non-setuid entry points.
> +      for file in ${
> +        optionalString (!headless) "VirtualBox VBoxSDL"
> +      } ${optionalString enableWebService "vboxwebsrv"} VBoxManage VBoxBalloonCtrl VBoxHeadless; do

Dumb question: Could we just use `for file in $(ls $out/bin); do` here? That list is the same as in `installPhase`.
