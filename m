From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: add nginx support
Date: Sun, 26 Apr 2026 15:55:26 +0000
Message-ID: <490234.rc3143743940@nixpkgs.nixlore.dev>
In-Reply-To: <490234.rc3120134553@nixpkgs.nixlore.dev>
References: <490234@nixpkgs.nixlore.dev> <490234.rc3120134553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490234#discussion_r3143743940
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

Is there a clean way to make this conditional on `ntfy-sh.nginx.enable` (presumably I can't use mkIf on options, can I?) ?

As-is, evaluation fails when *not* enabling the new nginx setting :(
