From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation missing on when to add a warning to aliases
Date: Fri, 03 Apr 2026 08:47:35 +0000
Message-ID: <493853.c4182587585@nixpkgs.nixlore.dev>
In-Reply-To: <493853@nixpkgs.nixlore.dev>
References: <493853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493853#issuecomment-4182587585
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sure the syntax for alias definitions can be the same
```nix
let
  warnAlias = message: newpackage: newpackage.overrideAttrs (prevAttrs: {
    meta = prevAttrs.meta // {
      problems = prevAttrs.meta.problems // {
        alias = { inherit message; };
      };
    };
  };
in
{
  oldName = warnAlias "'oldName' has been renamed to/replaced by 'newName'" newName;
}
```
i meant the performance overhead of overriding
