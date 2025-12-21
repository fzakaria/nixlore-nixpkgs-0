From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: 2.6.3 -> 2.7.2
Date: Sun, 21 Dec 2025 20:44:13 +0000
Message-ID: <473061.rc2638097262@nixpkgs.nixlore.dev>
In-Reply-To: <473061.patch.77e0d5e300a1@nixpkgs.nixlore.dev>
References: <473061@nixpkgs.nixlore.dev> <473061.patch.77e0d5e300a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473061#discussion_r2638097262
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix

These now fail binding to a multicast socket, because the sandbox is missing a proper route, normally fulfilled by the default route.

```
                _value = socket.inet_aton(_MDNS_ADDR) + socket.inet_aton(cast(str, interface))
>               listen_socket.setsockopt(socket.IPPROTO_IP, socket.IP_ADD_MEMBERSHIP, _value)
E               OSError: [Errno 19] No such device
```

The comment should be updated to reflect that.

> no multicast support in build sandbox
