From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 16 Sep 2025 15:26:27 +0000
Message-ID: <442904.rc2352881750@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2352881750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,402 @@
> [...]
> +
> +        # Install the UI files in the correct structure for the web server
> +        mkdir -p $out/usr/lib/portmaster/ui/modules/portmaster
> +        cp -r ${portmasterUI}/* $out/usr/lib/portmaster/ui/modules/portmaster/
> +
> +        # Create portmaster.zip with the Angular UI for compatibility
> +        echo "Creating portmaster.zip with Angular UI..."
> +        (cd ${portmasterUI} && zip -r $out/usr/lib/portmaster/portmaster.zip .)

```suggestion
        cd ${portmasterUI}
        zip -r $out/usr/lib/portmaster/portmaster.zip .
        cd -
```
