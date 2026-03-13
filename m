From: "Quincunx271" <Quincunx271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: `list-generations -p <profile>` does not work
Date: Fri, 13 Mar 2026 05:49:38 +0000
Message-ID: <499476.c4052932655@nixpkgs.nixlore.dev>
In-Reply-To: <499476@nixpkgs.nixlore.dev>
References: <499476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499476#issuecomment-4052932655
X-GitHub-Login: Quincunx271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the problem: this line hardcodes "system": https://github.com/NixOS/nixpkgs/blob/5d734348f6c43fcb1100aab32c319312783484d2/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py#L446

But it should be the profile name:

```
$ ls /nix/var/nix/profiles/system-profiles/
test  test-135-link  test-136-link  test-137-link
```
