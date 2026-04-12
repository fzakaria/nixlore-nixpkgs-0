From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: add warning on no updated channels
Date: Sun, 12 Apr 2026 15:36:50 +0000
Message-ID: <508121.c4231830208@nixpkgs.nixlore.dev>
In-Reply-To: <508121@nixpkgs.nixlore.dev>
References: <508121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508121#issuecomment-4231830208
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am thinking more that we should alert the user that using `--upgrade` or `--upgrade-all` with Flakes is probably not what the user expect since this will not upgrade their system, just the channels (that are not used in a Flakes system unless for adhoc usage with `import <nixpkgs>`, but even then generally it is recommended that the user set the channels as their Flake inputs instead).
>
> You're saying that we should emit a more specific warning, only if `flake == true`? This makes sense to me.

Actually, you should emit the warning when `flake == true`, regardless if the user has channels or not.
