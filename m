From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/music-assistant: add ports for spotify_connect, improve documentation
Date: Sun, 12 Jul 2026 19:22:19 +0000
Message-ID: <540462.c4952446854@nixpkgs.nixlore.dev>
In-Reply-To: <540462@nixpkgs.nixlore.dev>
References: <540462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540462#issuecomment-4952446854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That says "loopback only".

ufff...

```
 sudo ss -lptn | rg 1372
LISTEN 0      4096       127.0.0.1:38800      0.0.0.0:*    users:(("go-librespot",pid=1372,fd=6))
LISTEN 0      4096               *:36063            *:*    users:(("go-librespot",pid=1372,fd=8))
```

According to https://github.com/devgianlu/go-librespot/blob/master/README.md#example-minimal-zeroconf-configuration it is random if the port is 0, maybe also undefined.

On our instance no zeroconf_port is defined

```
sudo cat /var/lib/music-assistant/.musicassistant/.cache/spotify_connect--vweJ6YCT/config.yml | rg zeroconf
  "zeroconf_enabled": true,
    "type": "zeroconf",
    "zeroconf": {
```

According to https://github.com/devgianlu/go-librespot/blob/8331ce97269ac9b83f0796a6e0dc35a70a7761b4/config_schema.json#L173-L176 the default is 0.
