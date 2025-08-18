From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2025-08-15
Date: Mon, 18 Aug 2025 13:45:31 +0000
Message-ID: <434230.c3196997932@nixpkgs.nixlore.dev>
In-Reply-To: <434230@nixpkgs.nixlore.dev>
References: <434230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434230#issuecomment-3196997932
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OfBorg seems to consistently fail to build linux_xanmod

I don't think it even attempts to build it. The issue seems to be that it's [unable to correctly fetch and extract the source](https://logs.ofborg.org/?key=nixos/nixpkgs.434230&attempt_id=844d94e4-9995-47ba-832a-6840836d594f), which is either caused by GitLab or possibly OfBorg itself. This said, I can't reproduce it from my side.

```shellSession
$ nix-build -A linux_xanmod.src --check
checking outputs of '/nix/store/a9i2xvz5lallr0hvxsksgndrl1lml42c-source.drv'...

trying https://gitlab.com/api/v4/projects/xanmod%2Flinux/repository/archive.tar.gz?sha=6.12.42-xanmod1
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  234M    0  234M    0     0  5700k      0 --:--:--  0:00:42 --:--:-- 5836k
unpacking source archive /build/archive.tar.gz?sha=6.12.42-xanmod1
/nix/store/jyjjw5mxfqlq4rd09bagphkkxr8588bz-source
```

I also downloaded and extracted the archive manually and nothing seems wrong with it.
