From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqtt-exporter: fix scripts section
Date: Wed, 03 Dec 2025 14:53:29 +0000
Message-ID: <466886.c3607249074@nixpkgs.nixlore.dev>
In-Reply-To: <466886@nixpkgs.nixlore.dev>
References: <466886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466886#issuecomment-3607249074
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff : I think this fix is also needed for 25.11, I have the same issue there:
```
$ nix run nixpkgs/nixos-25.11#mqtt-exporter -- -h
Traceback (most recent call last):
  File "/nix/store/hr24j4mi0xsqlk0pac4zcwg0a58q5acd-mqtt-exporter-1.9.0/bin/.mqtt-exporter-wrapped", line 6, in <module>
    from mqtt_exporter.main import main
ImportError: cannot import name 'main' from 'mqtt_exporter.main' (/nix/store/hr24j4mi0xsqlk0pac4zcwg0a58q5acd-mqtt-exporter-1.9.0/lib/python3.13/site-packages/mqtt_exporter/main.py)

$ nix run nixpkgs/release-25.11#mqtt-exporter -- -h
Traceback (most recent call last):
  File "/nix/store/hr24j4mi0xsqlk0pac4zcwg0a58q5acd-mqtt-exporter-1.9.0/bin/.mqtt-exporter-wrapped", line 6, in <module>
    from mqtt_exporter.main import main
ImportError: cannot import name 'main' from 'mqtt_exporter.main' (/nix/store/hr24j4mi0xsqlk0pac4zcwg0a58q5acd-mqtt-exporter-1.9.0/lib/python3.13/site-packages/mqtt_exporter/main.py)
```
