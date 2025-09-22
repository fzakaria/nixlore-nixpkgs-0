From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.10 -> LTS 24.12
Date: Mon, 22 Sep 2025 15:02:23 +0000
Message-ID: <445213.c3319596386@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213#issuecomment-3319596386
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building the `network` package on macOS I always run into the following error:

```
2025-09-21T22:50:13.5432710Z network> Failures:
2025-09-21T22:50:13.5434300Z network> 
2025-09-21T22:50:13.5436440Z network>   Network/Socket/Types.hsc:1162:33:
2025-09-21T22:50:13.5436950Z network>   1) Network.Socket.bind successfully binds to a unix socket
2025-09-21T22:50:13.5440500Z network>        uncaught exception: ErrorCall
2025-09-21T22:50:13.5442330Z network>        pokeSockAddr: path is too long in SockAddrUnix "/nix/var/nix/builds/nix-build-network-3.2.8.0.drv-26832-1945523993/haskell-network-3bc0b3ce28dae698/socket-file", length 111, unixPathMax 104
2025-09-21T22:50:13.5445280Z network>        CallStack (from HasCallStack):
2025-09-21T22:50:13.5446450Z network>          error, called at Network/Socket/Types.hsc:1162:33 in network-3.2.8.0-3utn7siwrX632M5MyK6IUr:Network.Socket.Types
2025-09-21T22:50:13.5447490Z network> 
2025-09-21T22:50:13.5448280Z network>   To rerun use: --match "/Network.Socket/bind/successfully binds to a unix socket/" --seed 233786430
2025-09-21T22:50:13.5449180Z network> 
```

Is there a "secret" nix attribute/flag to patch the `network` package such that the unix socket path is shorter? Or would it make sense to disable tests on macOS?
