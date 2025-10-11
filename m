From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: follow upstream checkPhase
Date: Sat, 11 Oct 2025 00:15:22 +0000
Message-ID: <449436.c3392637516@nixpkgs.nixlore.dev>
In-Reply-To: <449436@nixpkgs.nixlore.dev>
References: <449436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449436#issuecomment-3392637516
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~]$ python3 -c "import socket; print(socket.gethostname())"
enormous-catfish.builder.nixos.org
```
```
>>> import socket
>>> host = socket.gethostname()
>>> host
'enormous-catfish.builder.nixos.org'
>>> addrinfo = socket.getaddrinfo(host, None, type=socket.SOCK_STREAM)
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/3agv0f00irjw4vqmrdbwkm5y8yj1bbjx-python3-3.12.11/lib/python3.12/socket.py", line 978, in getaddrinfo
    for res in _socket.getaddrinfo(host, port, family, type, proto, flags):
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known
```
That's because the hostname does not resolve.
