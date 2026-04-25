From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: remove 'banner' option, in favour of settings.Banner
Date: Sat, 25 Apr 2026 06:10:05 +0000
Message-ID: <509507.rc3141557866@nixpkgs.nixlore.dev>
In-Reply-To: <509507.rc3141448181@nixpkgs.nixlore.dev>
References: <509507@nixpkgs.nixlore.dev> <509507.rc3141448181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509507#discussion_r3141557866
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -225,6 +225,11 @@ in
>        [ "services" "openssh" "forwardX11" ]
>        [ "services" "openssh" "settings" "X11Forwarding" ]
>      )
> +    (lib.mkRemovedOptionModule [
> +      "services"
> +      "openssh"
> +      "banner"
> +    ] "Use services.openssh.settings.Banner instead.")

Ah, sorry about this.

The reason I marked this as removed is that they have different types:

`services.openssh.banner` had type `lib.types.nullOr lib.types.lines`
`services.openssh.settings.Banner` has type `lib.types.nullOr lib.types.path`

Perhaps https://github.com/NixOS/nixpkgs/blob/252c21ca7b5a6d17e67220834419070a841b59dd/lib/modules.nix#L1694-L1695 could be changed to give `replacementInstructions` more prominance?
