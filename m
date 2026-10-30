From: "rtkt" <rtkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build-support/appimage: error while loading shared libraries: libgpg-error.so.0
Date: Fri, 30 Oct 2026 09:14:20 +0000
Message-ID: <580890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580890
X-GitHub-Login: rtkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version
- Unstable (26.11)
### Problem
Appimage package of [Duckstation](https://github.com/stenzek/duckstation) requires libgpg-error to run. Without it the following error occurs:
```
➜  Misc-fast ./DuckStation-x64.appimage
DuckStation-x64.appimage installed in /home/rtkt/.cache/appimage-run/4d5c3dcfd9937dc9e77b8fcd5f879b8ec0c69551d5ed13462592073608542fca
/home/rtkt/.cache/appimage-run/4d5c3dcfd9937dc9e77b8fcd5f879b8ec0c69551d5ed13462592073608542fca/AppRun: error while loading shared libraries: libgpg-error.so.0: cannot open shared object file: No such file or directory
```
I know that it’s possible to add libgpg-error locally, and I’ve already done so. Also, I've seen #577994 and #573961
### Suggested fix
Return `libgpg-error` to AppImage's FHS environment

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580890
