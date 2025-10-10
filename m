From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Fri, 10 Oct 2025 10:36:43 +0000
Message-ID: <449896.r3322512301@nixpkgs.nixlore.dev>
In-Reply-To: <449896@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#pullrequestreview-3322512301
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Don't trust the GitHub UI's diff stat. I get the following locally for the second commit:

```
 8611 files changed, 16422 deletions(-)
```

No additions. All 16422 removals are in `python-packages.nix`.

There are only renames and line removals in that file. No rebuilds, no removed packages.

Also when comparing `builtins.length (builtins.attrNames python3Packages)` we get 10900 attributes before, and 10901 after. That's because the by-name logic adds this:

https://github.com/NixOS/nixpkgs/blob/5b9e7534b79a643ef4fd3cc2da22b8e0ca43bb2d/pkgs/top-level/by-name-overlay.nix#L56


I did not have a look at the migration script at all - but I am confident in the results I see.

I will not merge myself, because @mweinelt assigned himself explicitly.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
