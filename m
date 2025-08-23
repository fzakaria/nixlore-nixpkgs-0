From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "Merge remote-tracking branch 'origin/master' into staging-next"
Date: Sat, 23 Aug 2025 15:10:55 +0000
Message-ID: <436200.c3217097061@nixpkgs.nixlore.dev>
In-Reply-To: <436200@nixpkgs.nixlore.dev>
References: <436200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436200#issuecomment-3217097061
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to compare `the-bad-merge` and the commit from this PR. I'm hoping to get a diff that shows me what went _wrong_ on the bad merge. However, I don't get good results. Here's my approach:
> 
> ```
> git range-diff 28cafe5795ca21bd902bba7ce83cd4909a26c7b7~..28cafe5795ca21bd902bba7ce83cd4909a26c7b7 4bd0b9c7ab548711a03922851eebef7bc2ce9f1b~..4bd0b9c7ab548711a03922851eebef7bc2ce9f1b --creation-factor=100
> ```
> 
> I was hoping to see all those lines in `python-packages` that were accidentally removed, but I am not. I am just seeing _some_ of the changes that also appear in this PR :/

ftr, this needed an additional `--diff-merges=first-parent`, so the command would be:

```
git range-diff 28cafe5795ca21bd902bba7ce83cd4909a26c7b7~..28cafe5795ca21bd902bba7ce83cd4909a26c7b7 4bd0b9c7ab548711a03922851eebef7bc2ce9f1b~..4bd0b9c7ab548711a03922851eebef7bc2ce9f1b --diff-merges=first-parent --creation-factor=100
```

This shows the bad changes to `python-packages.nix`. Not in a reviewable way, though, way too long.
