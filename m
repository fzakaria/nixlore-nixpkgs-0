From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Thu, 07 Aug 2025 18:45:12 +0000
Message-ID: <430883.c3165348538@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3165348538
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will break things like https://github.com/systemd/systemd/blob/948b186f46d338c9cb7932816f334fd85a4ea6dd/units/systemd-ask-password-console.service#L17

@arianvp you sure? I am not sure about how this works in detail, but I assume `systemd-ask-password-console` asks for password to mount the rootfs? So if root fs is not even unlocked, how would `/nix` (not in a seperate partition) would be mounted?

How can we even access the fonts? like the way it is trying to access it here?

```
Aug 07 11:49:55 Ainz-NIX systemd-vconsole-setup[1051]: popen: /nix/store/g5fgsp4afxbm352jyyvk2yfygmnj7i57-gzip-1.14/bin/gzip -d -c /etc/kbd/keymaps/i386/qwerty/us.map.gz: No such file or directory
Aug 07 11:49:55 Ainz-NIX systemd-vconsole-setup[1051]: popen: /nix/store/g5fgsp4afxbm352jyyvk2yfygmnj7i57-gzip-1.14/bin/gzip -d -c /nix/store/mnsgwa8w8bxx8hicrsn8chj3q8vy39gz-kbd-2.7.1/share/keymaps/i386/qwerty/us.map.gz: No such file or directory
Aug 07 11:49:55 Ainz-NIX systemd-vconsole-setup[1051]: loadkeys: Unable to open file: us: No such file or directory
```
