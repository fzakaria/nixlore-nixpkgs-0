From: "iamkroot" <iamkroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Sat, 12 Sep 2026 16:37:42 +0000
Message-ID: <494870.rc3996865928@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.1d23deeaa38b@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.1d23deeaa38b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3996865928
X-GitHub-Login: iamkroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/web-service.nix b/nixos/modules/services/backup/kopia/web-service.nix
> @@ -0,0 +1,156 @@
> [...]
> +      in
> +      lib.nameValuePair "kopia-web-${name}" {
> +        description = "Kopia web UI for ${name}";
> +        requires = [ "kopia-repository-${name}.service" ];
> +        after = [ "kopia-repository-${name}.service" ];
> +        wantedBy = [ "multi-user.target" ];
> +        environment = {
> +          KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";

This is not enough for `ProtectSystem = "strict"` setup - we need to explicitly set `KOPIA_CACHE_DIRECTORY` and `KOPIA_LOG_DIR` to some place inside `/var/lib/kopia` (or add more paths to `ReadWritePaths`).
