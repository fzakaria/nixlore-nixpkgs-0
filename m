From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret2: init at 0.9.5
Date: Mon, 13 Apr 2026 17:33:25 +0000
Message-ID: <501874.rc3074729416@nixpkgs.nixlore.dev>
In-Reply-To: <501874.rc3073227113@nixpkgs.nixlore.dev>
References: <501874@nixpkgs.nixlore.dev> <501874.rc3073227113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501874#discussion_r3074729416
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +          netcat
> +          # don't wrap with iptables/nftables so that it uses the one from the
> +          # system path (depending on the networking firewall backend)
> +        ]
> +      }"
> +
> +    for file in "$ZAPRET_BASE/ipset"/*.sh; do
> +      if [ -x "$file" ]; then

Yes, some scripts are not standalone but rather sourced by other scripts for functions etc. So I only wrap the toplevel executable scripts so the libraries aren't touched
