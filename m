From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/garm: init
Date: Fri, 28 Aug 2026 06:13:09 +0000
Message-ID: <554709.rc3878325738@nixpkgs.nixlore.dev>
In-Reply-To: <554709.rc3871973418@nixpkgs.nixlore.dev>
References: <554709@nixpkgs.nixlore.dev> <554709.rc3871973418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554709#discussion_r3878325738
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/garm.nix b/nixos/modules/services/continuous-integration/garm.nix
> @@ -0,0 +1,193 @@
> [...]
> +
> +    systemd.services.garm = {
> +      description = "GitHub Actions Runner Manager (garm)";
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      preStart = ''
> +        install -m 0600 ${configFile} "$RUNTIME_DIRECTORY/config.toml"

This is using the units systemd credential to assemble the file, I don't see a way to do it with tmpfiles?

We could maybe install the file itself via tmpfiles and only inject the credentials here, but that feels weird too, as the RuntimeDirectory lifetime is bound to the units lifetime, and DynamicUser makes it impossible to chown the file correctly.
