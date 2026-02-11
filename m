From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: throne: no start tun mode
Date: Wed, 11 Feb 2026 17:30:54 +0000
Message-ID: <489183.c3885885222@nixpkgs.nixlore.dev>
In-Reply-To: <489183@nixpkgs.nixlore.dev>
References: <489183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489183#issuecomment-3885885222
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to enable `throne` itself for `tunMode.enable` to take effect.

```nix
programs.throne = {
  enable = true;
  tunMode.enable = true;
};
```

If you do this, you don't need to also add `throne` to `environment.systemPackages`
