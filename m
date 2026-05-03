From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Sun, 03 May 2026 08:30:14 +0000
Message-ID: <515904.rc3177846595@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3177394341@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3177394341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3177846595
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,309 @@
> [...]
> +  # Helper to build a nftables set.
> +  buildSet = type: flags: name: elements: ''
> +    set ${name} {
> +      type ${type}
> +      ${if flags != null then "flags ${flags}" else ""}
> +
> +      ${lib.optionalString (elements != [ ])
> +

IIRC the template result was without spaces, but I can remove it, as it's purely aesthetic
