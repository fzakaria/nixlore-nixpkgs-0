From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theia-ide: init at 1.77.0
Date: Thu, 10 Sep 2026 21:09:59 +0000
Message-ID: <561191.rc3983521641@nixpkgs.nixlore.dev>
In-Reply-To: <561191.patch.0ee636744c55@nixpkgs.nixlore.dev>
References: <561191@nixpkgs.nixlore.dev> <561191.patch.0ee636744c55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561191#discussion_r3983521641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
> @@ -0,0 +1,236 @@
> [...]
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    mkdir -p $out/share/theia-ide
> +    cp -vr applications/electron/dist/linux*-unpacked/resources $out/share/theia-ide
> +
> +    # patch redhat.java plugin with a jdk from nixpkgs
> +    pluginDir=$out/share/theia-ide/resources/app/plugins/redhat.java/extension
> +    if [ -d "$pluginDir" ]; then

When should that not exist?
