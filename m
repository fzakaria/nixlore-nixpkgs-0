From: "Ev357" <Ev357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5: fix svg loading
Date: Thu, 21 Aug 2025 23:38:28 +0000
Message-ID: <428697.c3212436099@nixpkgs.nixlore.dev>
In-Reply-To: <428697@nixpkgs.nixlore.dev>
References: <428697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428697#issuecomment-3212436099
X-GitHub-Login: Ev357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao

> When does it load svgs? Could you provide a reproducible example.

For me the main issue is the highlight and panel image that loads when typing japanese for example:

### broken version (the svg does not load so the corners are not rounded)
https://github.com/user-attachments/assets/b0d64d70-f527-4584-aa18-1031118c5c62

### fixed version
https://github.com/user-attachments/assets/defe2f0c-f489-40af-aa6f-c7c568b758a3

I don't know if this is the best way to reproduce this, but i think the "simplest" way would be with home manager directly because it involves actual configuration and i don't know how to make a minimal reproduction without blowing my system. Please tell me how if its possible.

The configuration basically just sets up fcitx5 with the `fcitx5-gtk` and `fcitx5-mozc` addons and also sets up a theme so the svg can be loaded.

You can trigger the japanese input with `Ctrl+Space`.

[flake.nix.txt](https://github.com/user-attachments/files/21927268/flake.nix.txt)
