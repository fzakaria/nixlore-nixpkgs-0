From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: fetch SSH submodules as HTTPS
Date: Thu, 14 Aug 2025 14:58:10 +0000
Message-ID: <433681.c3188768434@nixpkgs.nixlore.dev>
In-Reply-To: <433681@nixpkgs.nixlore.dev>
References: <433681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433681#issuecomment-3188768434
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not interested merging any on-by-default config for these insteadOf URLs; however, I **am** interested in merging something that would let you set these options in your specific derivation that involves submodules, so if the upstream remote had inconvenient or misshapen remotes, you could fix it up.

Something like this (very not attached to the specific names, syntax, etc):

```nix
fetchgit {
  ...
  postInit = ''
    git config --global url."https://github.com/".insteadOf ssh://git@github.com/
    git config --global url."https://gitlab.com/".insteadOf ssh://git@gitlab.com/
  '';
}
```

This derivation-specific code would then run as a hook in `clone` between `init_remote` and `checkout_ref`.
