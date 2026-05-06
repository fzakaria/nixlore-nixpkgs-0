From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pi-hole FTL remote code execution via newline injection in dns.interface configuration
Date: Wed, 06 May 2026 18:36:31 +0000
Message-ID: <517209.c4390899477@nixpkgs.nixlore.dev>
In-Reply-To: <517209@nixpkgs.nixlore.dev>
References: <517209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517209#issuecomment-4390899477
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Affected versions are >=6.6, <6.6.1. Latest version we've provided is 6.4.1 so we haven't been hit.

Assuming we did package 6.6, installations using the default setup would not be vulnerable: the module [sets the config option `misc.readOnly = true`](https://github.com/NixOS/nixpkgs/blob/91a8fee3aaf79348aa2dc1552a29fc1b786c5133/nixos/modules/services/networking/pihole-ftl.nix#L251-L254), so an attempt to set a config value via the web API is and the config file is not changed.

Users who manually override `misc.readOnly` to `false` in their config would be vulnerable.

Following the reproduction here https://github.com/pi-hole/FTL/security/advisories/GHSA-9cqv-839p-gpq2 (and adding some bits for auth):
```
$ curl -s -X PATCH http://localhost:8000/api/config -H "X-FTL-SID: HiNgCK+pEtqzYG6Zd2z/Dg=" -H "Content-Type: application/json"   -d '{"config":{"dhcp":{"active":true,"start":"10.0.2.0","end":"10.0.2.5","router":"10.0.2.15"}}}'
{"error":{"key":"forbidden","message":"The config is currently in read-only mode","hint":null},"took":0.00033211708068847656}¬                                                       

$ curl -s -X PATCH http://localhost:8000/api/config -H "X-FTL-SID: HiNgCK+pEtqzYG6Zd2z/Dg=" -H "Content-Type: application/json"   -d '{"config":{"dhcp":{"active":true,"start":"10.0.2.0","end":"10.0.2.5","router":"10.0.2.15"}}}'
{"error":{"key":"forbidden","message":"The config is currently in read-only mode","hint":null},"took":0.000337362289428711}¬                                                         

$ cat /etc/pihole/pihole.toml
[debug]
all = true

[files]
database = "/var/lib/pihole/pihole-FTL.db"
gravity = "/var/lib/pihole/gravity.db"
macvendor = "/var/lib/pihole/macvendor.db"

[files.log]
dnsmasq = "/var/log/pihole/pihole.log"
ftl = "/var/log/pihole/FTL.log"
webserver = "/var/log/pihole/webserver.log"

[misc]
dnsmasq_lines = []
privacylevel = 0
readOnly = true

[webserver]
domain = "pi.hole"
port = "8000"

[webserver.api]
pwhash = "$BALLOON-SHA256$v=1$s=1024,t=32$p2M4OlLbz2IetFKAhRbLTA==$qq7ANG2xvsLR9JWGUUgoqBSI7HTBRQd9LbgrYZiegn0="

[webserver.paths]
webhome = "/"
webroot = "/nix/store/0pbdy1a8zmkh9j2qj04nlkzr94klfm57-pihole-web-6.4.1/share/"

[webserver.tls]
cert = "/var/lib/pihole/tls.pem"
```
