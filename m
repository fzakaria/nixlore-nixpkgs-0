From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Sun, 16 Nov 2025 19:00:32 +0000
Message-ID: <442841.rc2532162393@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2532162393
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/thumbor.nix b/nixos/modules/services/web-apps/thumbor.nix
> @@ -0,0 +1,169 @@
> [...]
> +
> +    fileDescriptor = mkOption {
> +      type = types.nullOr types.str;
> +      default = null;
> +      description = ''
> +        The file descriptor number or path to Unix socket to listen for connections on (`port` and `listenAddress` will be ignored if this option is set).
> +      '';
> +    };

With the service supporting to receive a socket on a file descriptor, I think it would be better to start the service using systemd socket activation, both for boottime speedup and stability.
```suggestion
    listenStream = mkOption {
      type = types.str;
      default = "127.0.0.1:8888";
      example = "/run/thumbor/thumbor.sock";
      description = ''
        The stream which Thumbor listens to.

        see <https://www.freedesktop.org/software/systemd/man/systemd.socket.html#ListenStream=> for more information.
      '';
    };
```
