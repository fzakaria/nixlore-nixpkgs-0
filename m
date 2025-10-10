From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/safeeyes: Fails on start, and refuses to restart
Date: Fri, 10 Oct 2025 10:55:45 +0000
Message-ID: <441562.c3389356464@nixpkgs.nixlore.dev>
In-Reply-To: <441562@nixpkgs.nixlore.dev>
References: <441562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441562#issuecomment-3389356464
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix the issue like so:

```nix
systemd.user.services.safeeyes.serviceConfig.Restart = pkgs.lib.mkForce "always";
```

(I haven't tested it but it looks like 'on-failure' doesn't work as expected, maybe `safeeyes` does not exit with a non-zero status?)
