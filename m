From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: option to trigger nix-gc.service from nixos-upgrade.service
Date: Fri, 12 Sep 2025 14:27:30 +0000
Message-ID: <431363.c3285510175@nixpkgs.nixlore.dev>
In-Reply-To: <431363@nixpkgs.nixlore.dev>
References: <431363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431363#issuecomment-3285510175
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Cal-Nine you could workaround via:

```nix
systemd.services.nixos-upgrade.unitConfig.OnSuccess = "nix-gc.service";
```

not sure if the provided MR will be merged.
