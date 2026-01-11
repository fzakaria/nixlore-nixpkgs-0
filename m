From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brscan4: scanimage crashes with SIGABRT
Date: Sun, 11 Jan 2026 23:36:47 +0000
Message-ID: <471104.c3736351280@nixpkgs.nixlore.dev>
In-Reply-To: <471104@nixpkgs.nixlore.dev>
References: <471104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471104#issuecomment-3736351280
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also do get this error on stable NixOS 25.11, I think in order to narrow down the bug, a bisection is probably needed to find the potential commit that introduced this issue as there has been no recent change to the `brscan` versions (and thus binaries have been pinned for 2 years for `brscan4` at least), but I'm surprised a bit this cryptic error is happening.

I would need to find some time and probably to figure out how to properly achieve this pinpoint.

This issue also happens with brscan5 on my end (brscan4)

And is quite specific, `brscan4` or `brscan5` added in here or enabled can help trigger this issue :
```nix
    sane.extraBackends = with pkgs; [ sane-airscan ];
```
But `scanimage -L` doesn't crash if you enable `brscan5` or `brscan4` like so :
```nix
    sane = {
        brscan5.enable = true;
    };
```
So I'm quite surprised at the issue, I will check what `extraBackends` does in details, there might be clues as to why it is failing and how the backend is added/setup, I guess.

My logs of a successful run :

https://github.com/user-attachments/assets/261651c9-9f18-49a3-9b26-426de6d8acfa
