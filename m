From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: remove 'banner' option, in favour of settings.Banner
Date: Sat, 25 Apr 2026 04:35:39 +0000
Message-ID: <509507.rc3141448181@nixpkgs.nixlore.dev>
In-Reply-To: <509507.patch.667a124021ed@nixpkgs.nixlore.dev>
References: <509507@nixpkgs.nixlore.dev> <509507.patch.667a124021ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509507#discussion_r3141448181
X-GitHub-Login: eclairevoyant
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

The resultant error message:
```

Failed assertions:
- The option definition `services.openssh.banner' in `<path>' no longer has any effect; please remove it.
Use services.openssh.settings.Banner instead.
```
confused me at first, as I thought it was just the option getting removed entirely rather than renamed... (and the second line was not very visible within the rest of the output)
