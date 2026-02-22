From: "crueter" <crueter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eden: General comments
Date: Sun, 22 Feb 2026 18:12:59 +0000
Message-ID: <493088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493088
X-GitHub-Login: crueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging @marcin-serwin.

1. `aarch64-disable-fastmem.patch` is not needed, this was a red herring. The actual issue is fastmem isn't supported with 16KB page sizes on Asahi Linux.
2. These two are unnecessary as they default to off already:
```
    (lib.cmakeBool "YUZU_USE_EXTERNAL_SDL2" false)
    (lib.cmakeBool "YUZU_USE_BUNDLED_FFMPEG" false)
```
3. https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ed/eden/package.nix#L57-L89 - any reason not to use the premade archive?
4. `YUZU_USE_QT_MULTIMEDIA` is not functional for Qt 6 and we will eventually remove it upstream

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493088
