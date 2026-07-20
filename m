From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] storebackup: rename from storeBackup, enable structuredAttrs & strictDeps
Date: Mon, 20 Jul 2026 15:12:51 +0000
Message-ID: <489653.c5023844510@nixpkgs.nixlore.dev>
In-Reply-To: <489653@nixpkgs.nixlore.dev>
References: <489653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489653#issuecomment-5023844510
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i don't get why patchShebangs doesn't patch these 2 scripts after splitting the phases
```diff
diff '--color=auto' -r result-before/scripts/correct.sh result-final/scripts/correct.sh
1c1
< #!/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh
---
> #! /bin/sh
diff '--color=auto' -r result-before/scripts/cron-storebackup result-final/scripts/cron-storebackup
1c1
< #!/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/sh -e
---
> #! /bin/sh -e
```
they are clearly executable and start with a `#!` so `patchShebangs` should fix them up

edit: its `strictDeps`
