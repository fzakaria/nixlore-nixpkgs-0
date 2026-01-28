From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: fetcherVersion 3 hash is not consistent on github actions runners
Date: Wed, 28 Jan 2026 00:16:27 +0000
Message-ID: <484013.c3808232886@nixpkgs.nixlore.dev>
In-Reply-To: <484013@nixpkgs.nixlore.dev>
References: <484013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484013#issuecomment-3808232886
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently trying to reproduce it.

> These actions are run against commit https://github.com/diogotcorreia/dotfiles/commit/7766271a6fe7df93c1f44e146149971ef1a05ee6

I can't check this out locally after cloning the repo, I'll try https://github.com/diogotcorreia/dotfiles/commit/e0c05f5ef260117d0804391d412861133a7d827c instead with `discord-nordis` package as you said this is affected too.

`discord-nordic` was built on GHA:
- https://github.com/gepbird/diogotcorreia-dotfiles/actions/runs/21419792811/job/61676555766
- https://github.com/gepbird/diogotcorreia-dotfiles/actions/runs/21419792811/job/61676648417
- https://github.com/gepbird/diogotcorreia-dotfiles/actions/runs/21419792811/job/61676725150

In an upterm session I also tried `nix run nixpkgs#stress -- --cpu 4` then rebuilding `discord-nordic.pnpmDeps` a few times, I couldn't reproduce the issue. In case you want to get the same environment as me, I was doing this on https://github.com/gepbird/diogotcorreia-dotfiles/tree/pnpm-repro-attempt.

Maybe it's worth trying out older `fetcherVersions`, but I don't think that's related.

Let me know if you can find a consistent reproducer.

(I wonder if it was network related, for example the npm registry was silently misbehaving?)
