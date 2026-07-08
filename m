From: "diwangs" <diwangs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Wed, 08 Jul 2026 10:37:38 +0000
Message-ID: <537215.c4913921029@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-4913921029
X-GitHub-Login: diwangs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried this but sso login didn't work. It opened the browser signed in but the app remained stuck at sign in.

I think this could be fixed by adding `xdg-utils` to the `PATH`:

```nix
# line 142
--prefix PATH : ${
  lib.makeBinPath [
    python3
    nodejs
    xdg-utils
  ]
}
```
