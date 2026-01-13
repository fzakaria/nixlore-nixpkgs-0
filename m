From: "JPyke3" <JPyke3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Tue, 13 Jan 2026 22:48:03 +0000
Message-ID: <479368.c3746912029@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3746912029
X-GitHub-Login: JPyke3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was taking a bit of a dive into the Launcher Binary. Looks like the launcher is built with Go using `-X 'hytale-launcher/internal/build.Branch=release'`. when the branch is "release", it forces self-update checks. but if you patch it to anything else, it triggers a built-in skip:
  
```
level=WARN msg="skipping launcher update check since branch cannot self-update" branch=nix
```

We could patch the binary as the `release\x00.{8}go1.` pattern is pretty unique. ~~Just gave it a whirl on my own flake and it looks to still launch the game just fine?~~ Edit: Guess my session was cached, restarted the launcher and the login page is now borked because it's falling back to some sort of staging environment, damn :( 

 Could help with maintaining?
