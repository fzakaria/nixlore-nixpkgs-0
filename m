From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot.tmp: also clean /var/tmp on boot when cleanOnBoot is set
Date: Sat, 27 Jun 2026 06:16:02 +0000
Message-ID: <523600.c4815571986@nixpkgs.nixlore.dev>
In-Reply-To: <523600@nixpkgs.nixlore.dev>
References: <523600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523600#issuecomment-4815571986
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

```
D! /tmp 1777 root root
q /tmp     1777 root root 10d (shadowed, produces warning)
q /var/tmp 1777 root root 30d
```

After (no warning)

```
D! /tmp 1777 root root
D! /var/tmp 1777 root root
```

As I pointed earlier, we now deleting /var/tmp on boot too as promised instead of every 30 days
