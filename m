From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.anki-contanki: init at 1.0
Date: Sat, 18 Apr 2026 02:56:03 +0000
Message-ID: <507286.c4272494902@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286#issuecomment-4272494902
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I want to say is that I don't currently like how steep the learning curve is for packaging addons and wish for that to change.

Do you think it would help if a section is added to the nixpkgs manual that describes the process with solutions to common problems?

> The addon is [anki-to-pdf](https://github.com/AnKing-VIP/anki_to_pdf). I [packaged](https://github.com/hey2022/dotfiles/blob/879e7da83c7f2da38e7f51de0233da153596cb33/pkgs/anki/anki-to-pdf/default.nix) it a long time ago, so it doesn't use the config.json method you suggested and still crashes whenever you modify printing templates.

For that add-on, it would make sense to have the `styling.css`  files get created if they don't exist during `processUserFiles`.  For creating new templates, I think using `QFileDialog.getExistingDirectory` [here](https://github.com/AnKing-VIP/anki_to_pdf/blob/91aa4b47cc7e08fd1f5f327f3eb461319b77f868/src/pdf_exporter/export_templates.py#L62) could work. You could make the returned path relative to where the user says instead of `USER_FILES_PATH` when the directory doesn't already exist.
