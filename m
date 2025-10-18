From: "Nadim147c" <Nadim147c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar-lyric: 0.11.0 -> 0.12.0
Date: Sat, 18 Oct 2025 19:56:21 +0000
Message-ID: <440841.c3418772544@nixpkgs.nixlore.dev>
In-Reply-To: <440841@nixpkgs.nixlore.dev>
References: <440841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440841#issuecomment-3418772544
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm kind of confused. I made this PR because the new version of the waybar-lyric adds completion supports via cobra. That's why I added,
```nix
  nativeBuildInputs = [ installShellFiles ];
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd waybar-lyric \
            --bash <($out/bin/waybar-lyric _carapace bash) \
            --fish <($out/bin/waybar-lyric _carapace fish) \
            --zsh <($out/bin/waybar-lyric _carapace zsh)
  '';
```
But this PR hasn't been merged. On the other hand, the @r-ryantm bot has created pr (#450295) for newer version without adding the completion files.
