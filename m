From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 25 Nov 2025 00:04:50 +0000
Message-ID: <442904.rc2558082687@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2558082687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,279 @@
> [...]
> +      grep -A1 -B1 frontendDist tauri.conf.json5 || echo "frontendDist not found"
> +
> +      sed -i 's|"../../angular/dist/tauri-builtin"|"../angular/dist/tauri-builtin"|g' tauri.conf.json5 || {
> +        echo "Failed to update tauri.conf.json5, trying alternative path patterns..."
> +        sed -i 's|../../angular/dist/tauri-builtin|../angular/dist/tauri-builtin|g' tauri.conf.json5
> +      }
> +
> +      grep -A1 -B1 frontendDist tauri.conf.json5 || echo "frontendDist not found"

Please replace this with substituteInPlace --replace-fail
