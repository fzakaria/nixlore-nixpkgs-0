From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Tue, 10 Nov 2026 21:33:27 +0000
Message-ID: <481455.rc4530805077@nixpkgs.nixlore.dev>
In-Reply-To: <481455.rc4491672451@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.rc4491672451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4530805077
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    mkdir -p $gui/bin
> +    mv $out/bin/cfait-gui $gui/bin/cfait-gui
> +  '';
> +  # Wayland and X11 libs are required at runtime only for cfait-gui since winit uses dlopen
> +  postFixup = ''
> +    patchelf $gui/bin/cfait-gui --add-rpath "${
> +      lib.makeLibraryPath [
> +        wayland

Good catch, I somehow never used the import/export features 😬 .
