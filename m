From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: add nginx support
Date: Thu, 30 Apr 2026 09:02:37 +0000
Message-ID: <490234.rc3166789022@nixpkgs.nixlore.dev>
In-Reply-To: <490234.rc3120134553@nixpkgs.nixlore.dev>
References: <490234@nixpkgs.nixlore.dev> <490234.rc3120134553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490234#discussion_r3166789022
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -28,6 +28,20 @@ in
> [...]
> +      enable = lib.mkOption {
> +        default = false;
> +        type = lib.types.bool;
> +        description = "Whether to set up an nginx virtual host.";
> +      };
> +
> +      virtualHost = lib.mkOption {
> +        type = lib.types.str;

Oops, I misread the page-long error message. It actually just needed to spell "nonEmptyStr" (without `ing`). The check isn't enforced until the setting is actively read, so we don't need to check `ntfy-sh.nginx.enable` explicitly.
