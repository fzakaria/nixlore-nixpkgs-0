From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.anki-contanki: init at 1.0
Date: Sun, 12 Apr 2026 18:16:27 +0000
Message-ID: <507286.c4232283850@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286#issuecomment-4232283850
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you send me a list of these, so I can take a look at them?

Oops, it turns out I only had one other addon; I thought I had more.

The addon is [anki-to-pdf](https://github.com/AnKing-VIP/anki_to_pdf). I [packaged](https://github.com/hey2022/dotfiles/blob/879e7da83c7f2da38e7f51de0233da153596cb33/pkgs/anki/anki-to-pdf/default.nix) it a long time ago, so it doesn't use the config.json method you suggested and still crashes whenever you modify printing templates.

The solution I had was to prewrite the templates, but that was painful to figure out how as well. I wrote notes on how to create them after reading the source code. You can check out the directory I have: https://github.com/hey2022/dotfiles/tree/main/home/programs/anki/user-files/anki-to-pdf

The advantage for this addon if I did override the builtin open was that I could, even without patching the source code, easily find the file paths it would write to without needing to calculate the hash of the note name manually. Making it easier to transfer the config to the directory in user_files for Nix.
