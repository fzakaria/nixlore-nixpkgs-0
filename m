From: "BenZuckier" <BenZuckier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/resolvconf: check if posix acl is supported or fallback
Date: Thu, 19 Nov 2026 03:53:00 +0000
Message-ID: <586540.rc4624113073@nixpkgs.nixlore.dev>
In-Reply-To: <586540.rc4624032424@nixpkgs.nixlore.dev>
References: <586540@nixpkgs.nixlore.dev> <586540.rc4624032424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586540#discussion_r4624113073
X-GitHub-Login: BenZuckier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
> @@ -200,10 +200,16 @@ in
> [...]
> +          if ${lib.getExe' pkgs.acl "setfacl"} -R -m group:resolvconf:rwx /run/resolvconf 2>/dev/null; then
> +            ${lib.getExe' pkgs.acl "setfacl"} -R \
> +              -m group:resolvconf:rwx \
> +              -m default:group:resolvconf:rwx \
> +              /run/resolvconf
> +          else
> +            chmod 775 /run/resolvconf
> +          fi

didn't want to silence errors from the actual call in case it legitimately ran but errored. 
whereas if i just check first i can separate not supporting ACL from "actual errors"
