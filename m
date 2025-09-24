From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: move sshBackdoor to run.nix
Date: Wed, 24 Sep 2025 21:21:52 +0000
Message-ID: <445762.c3330758844@nixpkgs.nixlore.dev>
In-Reply-To: <445762@nixpkgs.nixlore.dev>
References: <445762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445762#issuecomment-3330758844
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you consider a completely separate file? I don't see much connection with run.nix either.

it's implemented by

```
   extraDriverArgs = mkIf config.sshBackdoor.enable [
      "--dump-vsocks=${toString config.sshBackdoor.vsockOffset}"
    ];
```

which is defined in `run.nix`

I can do a separate file though
