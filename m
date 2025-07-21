From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: don't throw without aliases
Date: Mon, 21 Jul 2025 22:34:07 +0000
Message-ID: <427246.c3099663564@nixpkgs.nixlore.dev>
In-Reply-To: <427246@nixpkgs.nixlore.dev>
References: <427246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427246#issuecomment-3099663564
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me! Thanks for this effort.

I think it would also make sense to get rid of the error message and return an empty set:
```nix
vmsByPlatform.${platform} or {}
```
If there aren't any VMs on that platform, we just return no VMs.
