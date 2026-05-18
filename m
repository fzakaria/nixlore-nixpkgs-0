From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth: broken by unrelated commit
Date: Mon, 18 May 2026 21:26:18 +0000
Message-ID: <521528.c4482374595@nixpkgs.nixlore.dev>
In-Reply-To: <521528@nixpkgs.nixlore.dev>
References: <521528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521528#issuecomment-4482374595
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you get to the dwproton change you've highlighted as the source of your problems?

I used the github commits page to see all the commits to unstable between the broken and working dates, then picked a commit inbetween, and tested it like this:

```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/COMMIT_HASH";
    ...
  }
}
```

When I do that on `e93bd807` it works, and on `cfd61f84` it doesnt 🤷
