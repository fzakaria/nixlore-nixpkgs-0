From: "3top1a" <3top1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: crashes when using GPU rendering with HIP
Date: Wed, 29 Jul 2026 10:54:47 +0000
Message-ID: <530702.c5116787618@nixpkgs.nixlore.dev>
In-Reply-To: <530702@nixpkgs.nixlore.dev>
References: <530702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530702#issuecomment-5116787618
X-GitHub-Login: 3top1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be still broken, at least on my machine.

```
git pull
nix run 'nixpkgs#nixpkgs-review' -- pr 546530 --pkgs pkgsRocm.blender
blender -d --debug-all # opengl backend
```

Simply opening the settings or switching to cycles causes a crash:
[blender-opening-settings.log](https://github.com/user-attachments/files/30501796/blender-opening-settings.log)
Also happens on the opengl backend. However, vulkan backend now opens a window and seems to work (but also crashes).
