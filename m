From: "emtxt" <emtxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: useOperatingSystemEtc doesn't make fish use operating system's /etc
Date: Sun, 11 Oct 2026 12:04:42 +0000
Message-ID: <484885.c6108829166@nixpkgs.nixlore.dev>
In-Reply-To: <484885@nixpkgs.nixlore.dev>
References: <484885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484885#issuecomment-6108829166
X-GitHub-Login: emtxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having a similar issue: installing `fish` creates `/etc/fish/conf.d/nix.fish` that sources `/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish`. However, `/etc/fish/conf.d/nix.fish` is not being sourced itself.

Note that `useOperatingSystemEtc` creates a Nix hook in `$out/etc/fish/config.fish`:
```fish
if test -f /etc/fish/config.fish && test /etc/fish/config.fish != (status filename)
  source /etc/fish/config.fish
end
```

However, `/etc/fish/config.fish` itself is not being created.
