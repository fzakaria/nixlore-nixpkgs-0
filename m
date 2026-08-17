From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flame: init at 2.4.0, add NixOS module
Date: Mon, 17 Aug 2026 16:28:29 +0000
Message-ID: <551448.rc3797206879@nixpkgs.nixlore.dev>
In-Reply-To: <551448.patch.0e283f6d067b@nixpkgs.nixlore.dev>
References: <551448@nixpkgs.nixlore.dev> <551448.patch.0e283f6d067b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551448#discussion_r3797206879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/flame.nix b/nixos/modules/services/web-apps/flame.nix
> @@ -0,0 +1,577 @@
> [...]
> +
> +        # Flame's initFiles logic checks for an existing data/flame.css to
> +        # copy into public/flame.css on every startup; seeding it here
> +        # (rather than writing public/flame.css directly) makes our CSS
> +        # survive Flame's own init step instead of being overwritten by
> +        # it, matching how Flame itself expects persisted custom CSS.
> +        cat > /var/lib/flame/app/data/flame.css <<'EOF'
> +        ${cfg.customCSS}

This should be written with nix to a file and then also use tmpfiles.
