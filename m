From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ssdpy: mark as broken on Darwin
Date: Fri, 07 Nov 2025 04:41:51 +0000
Message-ID: <459314.c3500680791@nixpkgs.nixlore.dev>
In-Reply-To: <459314@nixpkgs.nixlore.dev>
References: <459314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459314#issuecomment-3500680791
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of these failures are indeed test-only (like `lo` vs `lo0`). But some seem to suggest the package is broken on MacOS:
```
python3.13-ssdpy> self = <ssdpy.client.SSDPClient object at 0x106d29480>, proto = 'ipv6'
python3.13-ssdpy> port = 1900, ttl = 2, iface = b'lo', timeout = 5, address = None, args = ()
python3.13-ssdpy> kwargs = {}, allowed_protos = ('ipv4', 'ipv6')
python3.13-ssdpy> af_type = <AddressFamily.AF_INET6: 30>
python3.13-ssdpy>
python3.13-ssdpy>     def __init__(
python3.13-ssdpy>         self,
python3.13-ssdpy>         proto="ipv4",
python3.13-ssdpy>         port=1900,
python3.13-ssdpy>         ttl=2,
python3.13-ssdpy>         iface=None,
python3.13-ssdpy>         timeout=5,
python3.13-ssdpy>         address=None,
python3.13-ssdpy>         *args,
python3.13-ssdpy>         **kwargs
python3.13-ssdpy>     ):
python3.13-ssdpy>         allowed_protos = ("ipv4", "ipv6")
python3.13-ssdpy>         if proto not in allowed_protos:
python3.13-ssdpy>             raise ValueError(
python3.13-ssdpy>                 "Invalid proto - expected one of {}".format(allowed_protos)
python3.13-ssdpy>             )
python3.13-ssdpy>         self.port = port
python3.13-ssdpy>         if proto == "ipv4":
python3.13-ssdpy>             af_type = socket.AF_INET
python3.13-ssdpy>             self.broadcast_ip = ipv4_multicast_ip
python3.13-ssdpy>             self._address = (self.broadcast_ip, port)
python3.13-ssdpy>         elif proto == "ipv6":
python3.13-ssdpy>             af_type = socket.AF_INET6
python3.13-ssdpy>             self.broadcast_ip = ipv6_multicast_ip  # TODO: Support other ipv6 multicasts
python3.13-ssdpy>             self._address = (self.broadcast_ip, port, 0, 0)
python3.13-ssdpy>         self.sock = socket.socket(af_type, socket.SOCK_DGRAM, socket.IPPROTO_UDP)
python3.13-ssdpy>         self.sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
python3.13-ssdpy> >       self.sock.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_TTL, ttl)
python3.13-ssdpy> E       OSError: [Errno 22] Invalid argument
```
This is in the base `__init__` for `SSDPClient`, and I think it exposes this issue in CPython: https://github.com/python/cpython/issues/127344

I'd probably suggest that we mark this package as broken for Darwin then.
