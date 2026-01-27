From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.uosc-danmaku: init at 2.0.0
Date: Tue, 27 Jan 2026 23:38:56 +0000
Message-ID: <483731.c3808128024@nixpkgs.nixlore.dev>
In-Reply-To: <483731@nixpkgs.nixlore.dev>
References: <483731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483731#issuecomment-3808128024
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to work. here's an example of how to use it without having to install anything, translated mostly from the project's readme.

1. move `~/.config/mpv` out of the way if you already have mpv installed.
2. `nix-build --expr 'with import ./. {}; mpv.override { scripts = [ mpvScripts.uosc mpvScripts.uosc-danmaku ]; }'`
3. `./result/bin/mpv https://www.bilibili.com/video/BV1kx411o7Yo`
4. press backtick to bring up the mpv command window.
5. type `script-message open_add_source_menu` (you have to type it -- can't paste into mpv's command window).
6. paste `https://www.bilibili.com/video/BV1kx411o7Yo`
7. resume the video and you should see danmaku.

if you were using this daily you'd not do the above, but just install it and configure input or  script-opts inside ~/.config/mpv.

https://github.com/user-attachments/assets/79d5ab37-c3f2-4b9b-84ba-be1a68d69ef7
