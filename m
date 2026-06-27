From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snouty: 0.5.0 -> 0.6.1
Date: Sat, 27 Jun 2026 17:48:14 +0000
Message-ID: <536012.c4819831718@nixpkgs.nixlore.dev>
In-Reply-To: <536012@nixpkgs.nixlore.dev>
References: <536012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536012#issuecomment-4819831718
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In other news I also removed compilel time generation of shell completions, so this diff needs a small tweak:
>
> ```
>  38 ⋮    │  postInstall = ''
>  39 ⋮    │    installShellCompletion \
>  40 ⋮    │      $releaseDir/build/snouty-*/out/snouty.{bash,fish} \
>  41 ⋮    │      --zsh $releaseDir/build/snouty-*/out/_snouty
>     ⋮ 39 │  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
>     ⋮ 40 │    installShellCompletion --cmd snouty \
>     ⋮ 41 │      --bash <($out/bin/snouty completions bash) \
>     ⋮ 42 │      --zsh <($out/bin/snouty completions zsh) \
>     ⋮ 43 │      --fish <($out/bin/snouty completions fish)
>  42 ⋮ 44 │  '';
> ```
Whoa, what kind of diff format is this, never seen it before... (You can also just use GitHub's built in change suggestion thingy)
Btw I implemented the changes...
