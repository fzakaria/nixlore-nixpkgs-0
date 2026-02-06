From: "Dinth" <Dinth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/apparmor: causes `audit-rules-nixos.service` to fail
Date: Fri, 06 Feb 2026 15:11:22 +0000
Message-ID: <483085.c3860982269@nixpkgs.nixlore.dev>
In-Reply-To: <483085@nixpkgs.nixlore.dev>
References: <483085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483085#issuecomment-3860982269
X-GitHub-Login: Dinth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also having this problem, actually for a long time. Long story short, while 25.11 was still unstable, i have added audit to set up AppArmor notifications in my DE and was never working, erroring just like that.
```
  security.audit.enable = true;
  security.auditd.enable = true;
  security.audit.rules = [
    ...
  ];
```

This is my config and i removed the contents of security.audit.rules because it seems that no matter what rules i add there (or if any at all), the generated audit config always starts with:
```
-D
-b 1024
-f 1
-r 0
```
which seems to contain an error.
Right now (a few months later) im on stable 25.11 and the error still persists and i havent found a way of fixing it - which is quite weird as looking at public nix configurations on GH, there are quite few people using audit daemon for AppArmor notifications
