From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fw-fanctrl: Fails to start
Date: Sat, 19 Jul 2025 03:50:02 +0000
Message-ID: <426282.c3091475721@nixpkgs.nixlore.dev>
In-Reply-To: <426282@nixpkgs.nixlore.dev>
References: <426282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426282#issuecomment-3091475721
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you go,

```
# systemctl cat fw-fanctrl
# /etc/systemd/system/fw-fanctrl.service
[Unit]
After=multi-user.target
Description=Framework Fan Controller

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/x20pr6sjylk712bp9ya332qqzd6g1x2p-glibc-locales-2.40-66/lib/locale/locale-archive"
Environment="PATH=/nix/store/0qrgvvnnvw55xnk7bn8pbz2rqy6m8x15-coreutils-9.7/bin:/nix/store/zmxciylqkkfmdf2h218na01v3pxwsb95-findutils-4.10.0/bin:/nix/store/949qw4342ffgiblqqj8cd9s9jhmi>
Environment="TZDIR=/nix/store/qsylwd42s395f5q45mh7v9jhs0qz16zh-tzdata-2025b/share/zoneinfo"
ExecStart=/nix/store/658zhzw013ld76y1y5hcc8k33ly6xjdq-python3.13-fw-fanctrl-1.0.3/bin/fw-fanctrl --output-format JSON run --config /nix/store/wr1sl6qjxbkf5ciw8kj1yba33bl2z2by-configFil>
ExecStopPost=/nix/store/g1xbrcpn1vvvi68qn6c594w294hw0fpn-fw-ectool-0-unstable-2024-04-23/bin/ectool autofanctrl
Restart=always
Type=simple

[Install]
WantedBy=multi-user.target
```
