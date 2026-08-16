From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.telega: use MELPA rolling instead of stable
Date: Sun, 16 Aug 2026 05:43:01 +0000
Message-ID: <552866.rc3791048324@nixpkgs.nixlore.dev>
In-Reply-To: <552866.rc3790998272@nixpkgs.nixlore.dev>
References: <552866@nixpkgs.nixlore.dev> <552866.rc3790998272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552866#discussion_r3791048324
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
> @@ -147,10 +147,6 @@ lib.makeScope pkgs'.newScope (
>          # EXWM is not tagged very often, prefer it from elpa devel.
>          inherit (elpaDevelPackages) exwm;
>  
> -        # Telega uploads packages incompatible with stable tdlib to melpa
> -        # Prefer the one from melpa stable
> -        inherit (melpaStablePackages) telega;

Yes. The version between stable and unstable are too far (for both tdlib and telega). It is hard to support them at same. The current tdlib in nixpkgs can only support unstable telega. 

By the way, it is mainly caused by [weird tdlib release ](https://github.com/tdlib/td/issues/1718#issuecomment-953848719). I agree to use unstable telega and avoid stable override in top level emacs.
