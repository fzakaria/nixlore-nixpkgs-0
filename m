From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: add missing dependencies
Date: Fri, 10 Oct 2025 18:28:57 +0000
Message-ID: <449426.rc2421616312@nixpkgs.nixlore.dev>
In-Reply-To: <449426.rc2421567979@nixpkgs.nixlore.dev>
References: <449426@nixpkgs.nixlore.dev> <449426.rc2421567979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449426#discussion_r2421616312
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -94,11 +94,21 @@ in
> [...]
>          ]
> +        # Hide nm-applet in COSMIC in favor of COSMIC's built-in network manager applet
> +        ++ [
> +          (networkmanagerapplet.overrideAttrs (oldAttrs: {
> +            postPatch = (oldAttrs.postPatch or "") + ''
> +              sed -i '/^NotShowIn=/ s/;*$/;COSMIC;/' nm-applet.desktop.in
> +            '';
> +          }))

Thanks for the info, @Pandapip1 

I agree that the applet can be patched directly within the scope of this PR, as a separate commit.
I’ll update the PR with these changes over the weekend 🫡
