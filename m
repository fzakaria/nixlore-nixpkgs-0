From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dovecot: init at 2.4.2
Date: Mon, 23 Mar 2026 10:47:48 +0000
Message-ID: <500892.rc2974255001@nixpkgs.nixlore.dev>
In-Reply-To: <500892.patch.94a9e769731a@nixpkgs.nixlore.dev>
References: <500892@nixpkgs.nixlore.dev> <500892.patch.94a9e769731a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500892#discussion_r2974255001
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
> @@ -0,0 +1,89 @@
> [...]
> +    url = url {
> +      inherit (finalAttrs) version;
> +      inherit dovecotMajorMinor;
> +    };
> +    inherit hash;
> +  };
> +
> +  patches = patches fetchpatch ++ lib.optional isCurrentOnDarwin ./max_lookup_size.patch;

Can we apply this patch unconditionally (that is, on Linux etc. as well)? I think generally that is preferred.

And then if that works you can just move it to the patches list in dovecot_pigeonhole/2.4.nix.
