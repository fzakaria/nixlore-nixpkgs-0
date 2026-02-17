From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: facilitate using mainProgram on darwin
Date: Tue, 17 Feb 2026 19:16:48 +0000
Message-ID: <491451.c3916634888@nixpkgs.nixlore.dev>
In-Reply-To: <491451@nixpkgs.nixlore.dev>
References: <491451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491451#issuecomment-3916634888
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your time

> But why do you use make wrapper instead of just symlinking the bin?

I've used `ln` in other packages, this seemed a little more popular so thought I'd try this approach:

```
$ rg 'Applications.*\$out/bin/' . | rg -c 'makeWrapper'
87
$ rg 'Applications.*\$out/bin/' . | rg -c 'ln -s'
68
```

> And why would you not add this in the already existing install phase?

Actually, I forgot that I saw this the other day and wasn't sure why it wasn't already working:
https://github.com/n8henrie/nixpkgs/blob/95e67b73eeb8a9ee5664f6ec81456c34a6c3c71c/pkgs/by-name/zo/zotero/package.nix#L292

Let me investigate a little more.
