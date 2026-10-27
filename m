From: "neingeist" <neingeist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] obsidian: fix startupWMClass
Date: Tue, 27 Oct 2026 17:08:25 +0000
Message-ID: <579683.c6448396161@nixpkgs.nixlore.dev>
In-Reply-To: <579683@nixpkgs.nixlore.dev>
References: <579683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579683#issuecomment-6448396161
X-GitHub-Login: neingeist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure that the version of Obsidian on 26.05 has the altered startupWMclass that we needed to change in the desktop file. We may also need to backport the Obsidian updates as well for this fix to work.

Versions are a bit confusing: I'm on 26.05, Obsidian itself says Version 1.14.5/Installer 1.13.7, nixpkgs git branch and the nix store say 1.13.7:

```
❯ ls -l $(which obsidian)
lrwxrwxrwx 1 root root 72  1. Jan 1970  /etc/profiles/per-user/orange/bin/obsidian -> /nix/store/2f9z5qxb37wjnzm9mjss9mfvigyv1s0d-obsidian-1.13.7/bin/obsidian*
```

For now I have to override the package to fix the icon (by changing the `startupWMClass`), until the backport hits the right branch.
