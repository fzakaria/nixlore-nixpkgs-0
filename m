From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: follow upstream checkPhase
Date: Fri, 10 Oct 2025 23:18:32 +0000
Message-ID: <449436.c3392562763@nixpkgs.nixlore.dev>
In-Reply-To: <449436@nixpkgs.nixlore.dev>
References: <449436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449436#issuecomment-3392562763
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~cc @NixOS/darwin-core~~ sorry for the wrong pin.
What's the diff between hydra darwin build machine, github darwin build machine, users' local darwin build machine.
Why legacyPackages.aarch64-darwin.python313Packages.mpi4py failed only on hydra platform.

As far as i have tested, we can get hostname even in darwin sandbox enrionment via
```
python3 -c "import socket; print(socket.gethostname())"
```
I guess nix hdyra darwin build machine set their hostname to empty string with a blank placeholder ' '. That's why we failed in
```
host = socket.gethostname()
addrinfo = socket.getaddrinfo(host, None, type=socket.SOCK_STREAM)
```
cause the host string is ' ', and getaddrinfo complain host not provided.

cc @NixOS/infra can we set hostname to localhost via `sudo scutil --set HostName 'localhost'` on enormous-catfish.mac.nixos.org
