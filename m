From: "iamkroot" <iamkroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Sat, 12 Sep 2026 16:44:35 +0000
Message-ID: <494870.rc3996885187@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.1d23deeaa38b@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.1d23deeaa38b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3996885187
X-GitHub-Login: iamkroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/web-service.nix b/nixos/modules/services/backup/kopia/web-service.nix
> @@ -0,0 +1,156 @@
> [...]
> +      lib.nameValuePair "kopia-web-${name}" {
> +        description = "Kopia web UI for ${name}";
> +        requires = [ "kopia-repository-${name}.service" ];
> +        after = [ "kopia-repository-${name}.service" ];
> +        wantedBy = [ "multi-user.target" ];
> +        environment = {
> +          KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
> +        };

Do we also want to set `KOPIA_CHECK_FOR_UPDATES = "false";` here? New to nix, not sure what the convention is here.
