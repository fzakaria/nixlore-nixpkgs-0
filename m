From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: re-add
Date: Sun, 08 Nov 2026 20:24:46 +0000
Message-ID: <584534.c6726662955@nixpkgs.nixlore.dev>
In-Reply-To: <584534@nixpkgs.nixlore.dev>
References: <584534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584534#issuecomment-6726662955
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wow, sorry for all the spam. I just reworded my cherry-picked commit so it won't happen again.

I use this git hook to prevent links in messages showing up as references.
Most useful when doing operations needing force-pushes

```nix
programs.git.hooks = {
  commit-msg = pkgs.writeShellScript "commit-msg-gh-backlinks" ''
    # This prevents ALL backlinks from commit messages.
    # Simply replace all github.com links with www.github.com
    # https://github.com/orgs/community/discussions/23123#discussioncomment-3239240
    sed -i 's|https://github.com|https://www.github.com|g' "$1"
  '';
};
```
@rtucek might be useful for you too, your commit showed up here.
