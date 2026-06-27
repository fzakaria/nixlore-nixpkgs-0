From: "carlsverre" <carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snouty: 0.5.0 -> 0.6.1
Date: Sat, 27 Jun 2026 16:42:10 +0000
Message-ID: <536012.c4819247725@nixpkgs.nixlore.dev>
In-Reply-To: <536012@nixpkgs.nixlore.dev>
References: <536012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536012#issuecomment-4819247725
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good for now, although I'd like to fix snouty to avoid needing a patch.

In other news I also removed compilel time generation of shell completions, so this diff needs a small tweak:
```
 38 ⋮    │  postInstall = ''
 39 ⋮    │    installShellCompletion \
 40 ⋮    │      $releaseDir/build/snouty-*/out/snouty.{bash,fish} \
 41 ⋮    │      --zsh $releaseDir/build/snouty-*/out/_snouty
    ⋮ 39 │  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
    ⋮ 40 │    installShellCompletion --cmd snouty \
    ⋮ 41 │      --bash <($out/bin/snouty completions bash) \
    ⋮ 42 │      --zsh <($out/bin/snouty completions zsh) \
    ⋮ 43 │      --fish <($out/bin/snouty completions fish)
 42 ⋮ 44 │  '';
```
