From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 5.5.3 -> 5.6.0
Date: Thu, 03 Dec 2026 20:43:13 +0000
Message-ID: <596495.c7391684917@nixpkgs.nixlore.dev>
In-Reply-To: <596495@nixpkgs.nixlore.dev>
References: <596495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596495#issuecomment-7391684917
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On second glance, the fact that all these are Fish parameters and Fish is my default shell is highly suspicious. Maybe a recent rebuild left an earlier Fish version alive somewhere, I'll try to reboot or similar.

I don't think the Nix sandbox is so fragile. Try repairing your store using:

```sh
# run GC so the second command would complete faster, if this fails, continue
sudo nix-collect-garbage -d
sudo nix-store --verify --check-contents --repair
```

This might help, and if it doesn't, check your sandbox config in `nix.conf`
