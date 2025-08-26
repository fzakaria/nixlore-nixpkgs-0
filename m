From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: 0-unstable-2025-03-15 -> 0-unstable-2025-08-12
Date: Tue, 26 Aug 2025 16:07:43 +0000
Message-ID: <436749.c3224834717@nixpkgs.nixlore.dev>
In-Reply-To: <436749@nixpkgs.nixlore.dev>
References: <436749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436749#issuecomment-3224834717
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wegank how can we enable the autoupdate on it like occurred on some other packages by [nix-update](https://github.com/Mic92/nix-update)?

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates

something like this should work, as long as `rev` and `hash` are the only things which need to be changed across updates:
```nix
passthru.updateScript = unstableGitUpdater { };
```
