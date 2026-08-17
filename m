From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flame: init at 2.4.0, add NixOS module
Date: Mon, 17 Aug 2026 16:27:25 +0000
Message-ID: <551448.rc3797201569@nixpkgs.nixlore.dev>
In-Reply-To: <551448.patch.0e283f6d067b@nixpkgs.nixlore.dev>
References: <551448@nixpkgs.nixlore.dev> <551448.patch.0e283f6d067b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551448#discussion_r3797201569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/flame.nix b/nixos/modules/services/web-apps/flame.nix
> @@ -0,0 +1,577 @@
> [...]
> +          if ${lib.getExe pkgs.sqlite} /var/lib/flame/app/data/db.sqlite \
> +             "SELECT 1 FROM sqlite_master WHERE type='table' AND name='apps';" | grep -q 1; then
> +            break
> +          fi
> +          sleep 1
> +        done
> +        ${lib.getExe pkgs.sqlite} /var/lib/flame/app/data/db.sqlite < ${seedSql}
> +      '';

This should be in an extra service unit that runs after the main one started. This way we notice when it fails and than the mgiration can be restarted alone without restarting the entire service or crash looping it.
