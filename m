From: "Seikm" <Seikm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/scanservjs: settings (host/port) ignored in v3.0.4
Date: Thu, 05 Feb 2026 19:14:32 +0000
Message-ID: <475043.c3855702047@nixpkgs.nixlore.dev>
In-Reply-To: <475043@nixpkgs.nixlore.dev>
References: <475043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475043#issuecomment-3855702047
X-GitHub-Login: Seikm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary fix, I'm using a package that still contains the patch. (`pkgs-stable` points to a flake input that has the 25.11 branch)
```nix
systemd.services.scanservjs.serviceConfig.ExecStart = lib.mkForce (
    lib.getExe pkgs-stable.scanservjs
);
```

Additionally, the `services.scanservjs` module lacks common options found in other modules, such as `user`, `group`, and `package`. Maybe adding these would be a good idea?
