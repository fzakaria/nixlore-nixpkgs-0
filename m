From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Sun, 08 Mar 2026 03:35:20 +0000
Message-ID: <496820.c4018128118@nixpkgs.nixlore.dev>
In-Reply-To: <496820@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#issuecomment-4018128118
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What permissions should I set on the secret file if I don't know which user runs the openbao service?
> 
> It doesn't matter, leave default (root), systemd will create a copy of that file in memory in a location where openbao.service can access it.

I tried that with the TLS certificates from acme, and the bao service signals permission denied. It seems like the `bao` service user has to be granted access in some way.

```nix
          listener.default = {
            type = "tcp";
            address = "127.0.0.1:${toString cfg.port}";
            tls_cert_file = "${dir-cert}/cert.pem";
            tls_key_file = "${dir-cert}/key.pem";
          };
```
