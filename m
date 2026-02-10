From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: add `ignoredCompletionPackages` option
Date: Tue, 10 Feb 2026 18:34:08 +0000
Message-ID: <488867.c3879992234@nixpkgs.nixlore.dev>
In-Reply-To: <488867@nixpkgs.nixlore.dev>
References: <488867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488867#issuecomment-3879992234
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can happen if you use an out of tree module, as it wont be merged with the default.

E.g. if the out of tree module does this:
```
programs.fish.completionPackages = [ mySpecialPackage ];
```

And you the user don't set `completionPackages = systemPackages`, you'll now only have generated completions for `mySpecialPackage`.
