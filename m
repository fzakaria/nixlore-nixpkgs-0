From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/garm: init
Date: Thu, 27 Aug 2026 13:06:43 +0000
Message-ID: <554709.rc3871973418@nixpkgs.nixlore.dev>
In-Reply-To: <554709.patch.47c01f1aea34@nixpkgs.nixlore.dev>
References: <554709@nixpkgs.nixlore.dev> <554709.patch.47c01f1aea34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554709#discussion_r3871973418
X-GitHub-Login: SuperSandro2000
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

This should be using tmpfiles.
