From: "goremil" <goremil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Window is empty
Date: Sun, 25 Oct 2026 22:41:40 +0000
Message-ID: <578970.c6404416481@nixpkgs.nixlore.dev>
In-Reply-To: <578970@nixpkgs.nixlore.dev>
References: <578970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578970#issuecomment-6404416481
X-GitHub-Login: goremil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here on 3ec6363 (x86_64-linux, Plasma on Wayland, NVIDIA). Obsidian 1.14.5
renders normally when built against Electron 42:

  pkgs.obsidian.override { electron = pkgs.electron_42; }

So the regression seems to come with Electron 43.8.3 (the previous lock had
Obsidian 1.14.4 on Electron 43.7.11, which worked).

**Edit:** not an Electron 43.8.3 regression after all; clearing the caches fixes it, see below.
