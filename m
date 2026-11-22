From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/phpfpm: more aggressive hardening
Date: Sun, 22 Nov 2026 22:57:21 +0000
Message-ID: <591856.rc4660439965@nixpkgs.nixlore.dev>
In-Reply-To: <591856.patch.0c0b4858e136@nixpkgs.nixlore.dev>
References: <591856@nixpkgs.nixlore.dev> <591856.patch.0c0b4858e136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591856#discussion_r4660439965
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -395,6 +395,26 @@ in
>              RuntimeDirectoryPreserve = true; # Relevant when multiple processes are running
>              Restart = "always";
>              WatchdogSec = 15;

```suggestion
            WatchdogSec = 15;
            MemoryDenyWriteExecute = true; # for pcre2 jit
```

I like being explicit about decisions made in the systemd unit.
