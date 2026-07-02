From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ktexteditor: dbus-broker killed by 0-byte conf file
Date: Thu, 02 Jul 2026 18:38:31 +0000
Message-ID: <537567.c4869380789@nixpkgs.nixlore.dev>
In-Reply-To: <537567@nixpkgs.nixlore.dev>
References: <537567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537567#issuecomment-4869380789
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, just for completeness sake, repairing the nix store fixed the issue:

```
❯ sudo nix-store --verify --check-contents --repair
reading the Nix store...
checking path existence...
checking link hashes...
checking store hashes...
path '/nix/store/yqvvygzan89qhxgnikpbqf9d5vx7dzp5-ktexteditor-6.27.0' was modified! expected hash 'sha256:1dcfq46ar6rrfnpshiclnn5slqzhqy6k2dz5wd9c9gjbgbhvyqgl', got 'sha256:1slsf3fajx95ipgwa1qcjxsf081jp5c30dcazqfnlpkvq44lpy2c'
copying path '/nix/store/yqvvygzan89qhxgnikpbqf9d5vx7dzp5-ktexteditor-6.27.0' from 'https://cache.nixos.org'...
```
