From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: compatibility tools missing fonts - displays missing character squares
Date: Tue, 09 Jun 2026 20:40:28 +0000
Message-ID: <527373.c4663821677@nixpkgs.nixlore.dev>
In-Reply-To: <527373@nixpkgs.nixlore.dev>
References: <527373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527373#issuecomment-4663821677
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was seeing this when running a strace on the launcher with `-f`. Saw it trying to access the `/usr/share/fonts` directory.
```
1261799:[pid 117672] openat(AT_FDCWD, "/usr/share/fonts/noto/NotoSans[wdth,wght].ttf", O_RDONLY) = -1 ENOENT (No such file or directory)
1261802:[pid 117672] openat(AT_FDCWD, "/usr/share/fonts/noto/NotoSans[wdth,wght].ttf", O_RDONLY) = -1 ENOENT (No such file or directory)
1261816:[pid 117672] access("/usr/share/fonts/noto/NotoSans[wdth,wght].ttf", R_OK <unfinished ...>
1261844:(yad:117672): Pango-WARNING **: 15:25:44.379: failed to create cairo scaled font, expect ugly output. the offending font is 'Noto Sans Bold 12'
1261851:(yad:117672): Pango-WARNING **: 15:25:44.380: font_face status is: file not found
1261856:(yad:117672): Pango-WARNING **: 15:25:44.380: scaled_font status is: file not found
```
Maybe that's why it's having issues. Saw there were other relevant issues here:
- https://github.com/NixOS/nixpkgs/issues/209424
- https://github.com/NixOS/nixpkgs/pull/195521
