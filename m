From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nemorosa: init service
Date: Tue, 06 Jan 2026 11:48:56 +0000
Message-ID: <462968.rc2664669243@nixpkgs.nixlore.dev>
In-Reply-To: <462968.rc2659976374@nixpkgs.nixlore.dev>
References: <462968@nixpkgs.nixlore.dev> <462968.rc2659976374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462968#discussion_r2664669243
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/nemorosa.nix b/nixos/modules/services/torrent/nemorosa.nix
> @@ -0,0 +1,228 @@
> [...]
> +          ExecStart = ''
> +            ${getExe cfg.package} --server --config ${configPath}
> +          '';
> +          LoadCredential = secretsReplacement.credentials;
> +
> +          # DynamicUser so settings like ProtectSystem=strict are used
> +          Type = "simple";
> +          DynamicUser = true;

Have you tested the module on your infra? I'm mostly curious about your removal of the read-write bind mounts for the link directories.
