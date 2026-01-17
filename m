From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/console: ensure colors list is empty or contains 16 elements
Date: Sat, 17 Jan 2026 12:10:53 +0000
Message-ID: <478427.r3673931484@nixpkgs.nixlore.dev>
In-Reply-To: <478427@nixpkgs.nixlore.dev>
References: <478427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478427#pullrequestreview-3673931484
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I've also checked whether we shouldn't allow for an optional `0x` prefix, but it seems that the prefix is implied and appended automatically somewhere down the line - if you do:

```nix
console.colors = ["0x000000", ...];
```

... then the kernel gets angry:

```
Booting kernel: `0x0x' invalid for parameter `vt.default_red'
```

... so the check looks nice as-is.

Reviewed-by: Patryk27 <Patryk27@users.noreply.github.com>
