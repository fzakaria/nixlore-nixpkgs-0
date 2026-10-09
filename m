From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: masterpdfeditor: crash with pdf
Date: Fri, 09 Oct 2026 10:31:20 +0000
Message-ID: <570314.c6079121786@nixpkgs.nixlore.dev>
In-Reply-To: <570314@nixpkgs.nixlore.dev>
References: <570314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570314#issuecomment-6079121786
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
[pid 27397] openat(AT_FDCWD, "/usr/local/share/fonts", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
[pid 27397] openat(AT_FDCWD, "/usr/share/X11/fonts/TTF", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
[pid 27397] openat(AT_FDCWD, "/usr/share/X11/fonts/Type1", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
[pid 27397] openat(AT_FDCWD, "/usr/share/fonts", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
masterpdfeditor5: ../fpdf/xfa/src/fxfa/src/app/xfa_fontmgr.cpp:1094: virtual IFX_Font* CXFA_DefFontMgr::GetDefaultFont(XFA_HDOC, FX_WSTR, FX_DWORD, FX_WORD): Assertion `pFont != NULL' failed.
```
Looks it trips on trying to parse that PDF's XFA forms. NixOS doesn't have those FHS paths. Not sure if there is a clean fix on the package itself, since it's close-source.
