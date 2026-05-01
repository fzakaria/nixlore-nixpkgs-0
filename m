From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.2.0340 -> 9.2.0341
Date: Fri, 01 May 2026 18:04:11 +0000
Message-ID: <514503.c4360819717@nixpkgs.nixlore.dev>
In-Reply-To: <514503@nixpkgs.nixlore.dev>
References: <514503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514503#issuecomment-4360819717
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess we have to just wait until staging gets merged into master again.

Here's an overlay that can be used as a workaround until then. (It just fetches and applies the change from vim/vim@86dcb1878cdbd0a8af61664b14f034398e319026.)
```
final: prev: {
  vim = prev.vim.overrideAttrs (old: {
    patches = (old.patches or []) ++ [
      (prev.fetchpatch {
        url = "https://github.com/vim/vim/commit/86dcb1878cdbd0a8af61664b14f034398e319026.patch";
        sha256 = "sha256-nH+j6sZPLM0jx6NwK+x4StlBPfnTQQldka2JTBeJunM=";
      })
    ];
  });
}
```
