From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 16 Sep 2025 15:25:46 +0000
Message-ID: <442904.rc2352879854@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2352879854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,402 @@
> [...]
> +        # Install systemd service
> +        if [ -f "packaging/linux/portmaster.service" ]; then
> +          install -m644 packaging/linux/portmaster.service $out/usr/lib/systemd/system/
> +        elif [ -f "desktop/linux/portmaster.service" ]; then
> +          install -m644 desktop/linux/portmaster.service $out/usr/lib/systemd/system/
> +        else
> +          # Create a basic systemd service
> +          cat > $out/usr/lib/systemd/system/portmaster.service << 'EOF'

This should live in the service.
