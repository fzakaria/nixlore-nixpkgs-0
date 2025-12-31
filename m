From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mochi: 1.18.11 -> 1.20.5
Date: Wed, 31 Dec 2025 16:36:45 +0000
Message-ID: <471687.r3621133959@nixpkgs.nixlore.dev>
In-Reply-To: <471687@nixpkgs.nixlore.dev>
References: <471687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471687#pullrequestreview-3621133959
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@fvj this looks great, thanks!
(sorry for the the delay in responding, i hope your holidays went well!)

now that `meta.mainProgram` is set, `nix run` doesn't work (on darwin):

```shell
$ nix run .#mochi --impure
error: unable to execute '/nix/store/3xksmjrxl3lj6jamnc5r07zy8lqhccks-mochi-1.20.5/bin/mochi': No such file or directory
```

...but that's an easy fix, for Obsidian we make a wrapper and place that where nix expects:

https://github.com/NixOS/nixpkgs/blob/c0b0e0fddf73fd517c3471e546c0df87a42d53f4/pkgs/by-name/ob/obsidian/package.nix#L123

Reviewed-by: dibenzepin <dibenzepin@users.noreply.github.com>
