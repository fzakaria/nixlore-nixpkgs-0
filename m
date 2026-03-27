From: "rafaelcga" <rafaelcga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 27 Mar 2026 12:23:26 +0000
Message-ID: <446307.c4142219650@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4142219650
X-GitHub-Login: rafaelcga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I was observing that since adopting the updated modules of this PR, my systems using CrowdSec would get stuck at `restarting sysinit-reactivation.target` on a `nixos-rebuild`. Upon taking a look using `systemctl list-jobs` I saw that the deadlock was being caused by `crowdsec-firewall-bouncer-register.service`; more concretely due to the ExecStartPost condition never being met. To fix this we just need to add `--no-block` to it to execute it asynchronously:

```
# Fixes deadlock when performing a nixos-rebuild
ExecStartPost = "+systemctl --no-block try-restart crowdsec-firewall-bouncer.service";
```

Edit: I believe this could be the fix for [this issue](https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4130325194).
