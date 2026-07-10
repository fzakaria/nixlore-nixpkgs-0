From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/matrix-authentication-service: fix extra config file loading
Date: Fri, 10 Jul 2026 15:06:01 +0000
Message-ID: <537261.c4936685753@nixpkgs.nixlore.dev>
In-Reply-To: <537261@nixpkgs.nixlore.dev>
References: <537261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537261#issuecomment-4936685753
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll drop a patch soon, here's a temporary fix for anyone with similar issue. I've tested it and now my MAS service is working again:

```nix
systemd.services.matrix-authentication-service.serviceConfig.ExecStart = lib.mkForce ''
  ${lib.getExe config.services.matrix-authentication-service.package} server \
    --config /run/matrix-authentication-service/config.yaml \
    --config %d/config-0
'';
```

If you have more `extraConfigFiles`, you should add them by incrementing the number after `config-`, like that:
```
--config %d/config-0 \
--config %d/config-1 \
...
```

These numbers are generated here:
https://github.com/NixOS/nixpkgs/blob/0bb7ec54c8483066ec9d7720e780a5caa71f8612/nixos/modules/services/matrix/matrix-authentication-service.nix#L48-L50
