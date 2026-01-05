From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nemorosa: init service
Date: Mon, 05 Jan 2026 11:18:39 +0000
Message-ID: <462968.rc2661156948@nixpkgs.nixlore.dev>
In-Reply-To: <462968.rc2659976374@nixpkgs.nixlore.dev>
References: <462968@nixpkgs.nixlore.dev> <462968.rc2659976374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462968#discussion_r2661156948
X-GitHub-Login: undefined-landmark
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

My reasoning was that we need `User` and `Group` to make sure the service can create hardlinks to existing files. A `DynamicUser` most likely doesn't have the correct permissions, depending on the setup. 

`DynamicUser` also does some hardening by default: https://man7.org/linux/man-pages/man5/systemd.exec.5.html. Because of that I thought combining all might be a good idea. However I think `ProtectSystem=strict` might prevent hardlink creation. 

I think removing `DynamicUser` is best. Do you have any suggestions for additional hardening?
