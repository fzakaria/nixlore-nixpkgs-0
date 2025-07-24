From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: force local installation
Date: Thu, 24 Jul 2025 12:49:32 +0000
Message-ID: <427805.c3113350016@nixpkgs.nixlore.dev>
In-Reply-To: <427805@nixpkgs.nixlore.dev>
References: <427805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427805#issuecomment-3113350016
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But, it still fails to execute for me because it tries to write an updated lockfile

That file should be written on your system. Are you setting MIX_INSTALL_DIR? Otherwise it should be `~/.cache/mix`. I'd check the permissions on the destination dir (installdir). https://github.com/elixir-lsp/elixir-ls/blob/5fa0313564fcfbe0267e8475de41fe45b4be7efb/scripts/installer.exs#L463C1-L471C1

```
𑁱 eza -lg ~/.cache/mix/installs/elixir-1.18.4-erts-15.2.7/cd284cb6454f014e7317b45ad58f822b/
drwxr-xr-x    - adam users 31 May 09:33 _build
drwxr-xr-x    - adam users 31 May 09:33 deps
.rw-r--r-- 2.6k adam users 31 May 09:33 mix.lock
```
