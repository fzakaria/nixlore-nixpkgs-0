From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Fri, 10 Oct 2025 01:36:14 +0000
Message-ID: <440513.rc2418311850@nixpkgs.nixlore.dev>
In-Reply-To: <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2418311850
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/gunicorn/default.nix b/nixos/modules/services/web-servers/gunicorn/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +        wantedBy = [ "sockets.target" ];
> +        socketConfig = {
> +          ListenStream = inst.socket.address;
> +          SocketUser = inst.socket.user;
> +          SocketGroup = inst.socket.group;
> +          SocketMode = inst.socket.mode;
> +        };
> +      }

Systemd should probably take care of the TCP sockets as well.

```suggestion
      {
        wantedBy = [ "sockets.target" ];
        socketConfig = {
          ListenStream = inst.socket.address;
          SocketUser = lib.mkIf (inst.socket.type == "unix") inst.socket.user;
          SocketGroup = lib.mkIf (inst.socket.type == "unix") inst.socket.group;
          SocketMode = lib.mkIf (inst.socket.type == "unix") inst.socket.mode;
        };
      }
```
