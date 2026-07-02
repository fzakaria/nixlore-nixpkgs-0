From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ktexteditor: dbus-broker killed by 0-byte conf file
Date: Thu, 02 Jul 2026 16:40:05 +0000
Message-ID: <537567.c4868088007@nixpkgs.nixlore.dev>
In-Reply-To: <537567@nixpkgs.nixlore.dev>
References: <537567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537567#issuecomment-4868088007
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I guess you are right that something on my side is corrupted. I ran this test script on my system:

```shell
#!/usr/bin/env bash

out=$(nix eval --raw "github:NixOS/nixpkgs/6c03813f476b#kdePackages.ktexteditor.outPath")
echo $out
nix copy --from https://cache.nixos.org "$out"
ls -l "$out/share/dbus-1/system.d/org.kde.ktexteditor6.katetextbuffer.conf"
```

For me, the output is:

```
/nix/store/yqvvygzan89qhxgnikpbqf9d5vx7dzp5-ktexteditor-6.27.0
-r--r--r-- 1 root root 0 Jan  1  1970 /nix/store/yqvvygzan89qhxgnikpbqf9d5vx7dzp5-ktexteditor-6.27.0/share/dbus-1/system.d/org.kde.ktexteditor6.katetextbuffer.conf
```

Which shows an empty file. If I run the same script against a "good" revision like b5aa0fbd538984f6e3d201be0005b4463d8b09f8 :

```
/nix/store/i2iwdalxlmp45rk903mvams755hzrx7b-ktexteditor-6.27.0
-r--r--r-- 1 root root 423 Jan  1  1970 /nix/store/i2iwdalxlmp45rk903mvams755hzrx7b-ktexteditor-6.27.0/share/dbus-1/system.d/org.kde.ktexteditor6.katetextbuffer.conf
```

Which shows the correct file. Next, I ran the offending one on a completely seperate system, and it had the correct file without any problems.

I wonder why this did happen, and why all the elaborate hashings and checks did not catch it.  Anyway, this issue can be closed as it is not a package problem but rather one on my specific system. Thanks for your time!
