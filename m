From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.gtk: remove duplicate darwin flag
Date: Wed, 25 Nov 2026 10:17:01 +0000
Message-ID: <592520.rc4693410767@nixpkgs.nixlore.dev>
In-Reply-To: <592520.patch.d8b5a7be2f38@nixpkgs.nixlore.dev>
References: <592520@nixpkgs.nixlore.dev> <592520.patch.d8b5a7be2f38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592520#discussion_r4693410767
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -41,7 +41,7 @@ self: super:
>      # gtk/gtk3 needs to be told on Darwin to use the Quartz
>      # rather than X11 backend (see eg https://github.com/gtk2hs/gtk2hs/issues/249).
>      gtk3 = appendConfigureFlag "-f have-quartz-gtk" super.gtk3;
> -    gtk = appendConfigureFlag "-f have-quartz-gtk" super.gtk;
> +    gtk = appendConfigureFlag "-fhave-quartz-gtk" super.gtk;

```suggestion
    gtk = enableCabalFlag "have-quartz-gtk" super.gtk;
```
