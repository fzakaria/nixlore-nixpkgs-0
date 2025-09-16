From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 16 Sep 2025 15:21:45 +0000
Message-ID: <442904.rc2352868928@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2352868928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,402 @@
> [...]
> +      # Since we can't go up directories in Nix sandbox, we create it locally
> +      mkdir -p angular/dist/tauri-builtin
> +
> +      # Copy the built Angular app to where Tauri expects it
> +      cp -r ${portmasterUI}/* angular/dist/tauri-builtin/
> +
> +      # Modify the tauri.conf.json5 to point to our local angular directory
> +      if [ -f tauri.conf.json5 ]; then

Isn't that file always existing?
