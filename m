From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nemorosa: init service
Date: Tue, 06 Jan 2026 13:09:36 +0000
Message-ID: <462968.rc2664875297@nixpkgs.nixlore.dev>
In-Reply-To: <462968.rc2659976374@nixpkgs.nixlore.dev>
References: <462968@nixpkgs.nixlore.dev> <462968.rc2659976374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462968#discussion_r2664875297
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

Yes, with the current version I only had to adjust the UMask to 002, so the torrent client could save additional files to the link dir, in the case of a partial match. Might make sense to set this for the module, as the default user is different from the default torrent client user.

As for `ReadWritePaths=`, with `DynamicUser=True` this was necessary, as it implies `ProtectSystem=strict`. I changed it to `ProtectSystem=full`. So this no longer holds:

> If set to "strict" the entire file system hierarchy is mounted read-only. (...) ReadWritePaths= may be used to exclude specific directories from being made read-only.

I believe this change is necessary, since to create a hardlink we need rw permission on the target, because of `fs.protected_hardlinks = 1`, and the link dir. The target can be in many places, depending on how the torrent client is setup. Adding all those places to `ReadWritePaths=` would be a bit cumbersome for the user.
