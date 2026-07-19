From: "D4Delta" <D4Delta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building Nix requires upgrading Nix
Date: Sun, 19 Jul 2026 10:04:50 +0000
Message-ID: <461925.c5015304615@nixpkgs.nixlore.dev>
In-Reply-To: <461925@nixpkgs.nixlore.dev>
References: <461925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461925#issuecomment-5015304615
X-GitHub-Login: D4Delta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue, rather than having to upgrade your whole system to `nixos-25.05`, just to upgrade it to the latest `nixos-unstable`, you can first create a temporary shell with the right nix version : 
```
nix shell github:nixos/nixpkgs?ref=nixos-25.05#nix
```
Then, you can manually (without nixos-rebuild) build your system using those commands:
```
nix build /etc/nixos#nixosConfigurations.$(hostname).config.system.build.toplevel
/etc/nixos/result/bin/switch-to-configuration boot
```
I can confirm this works to upgrade from nixos 23.05 to 26.05 (which is pretty neat, I wouldn't even attempt this on a "regular" distro like ubuntu or arch).
