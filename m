From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Tue, 12 Aug 2025 09:37:22 +0000
Message-ID: <431307.c3178559911@nixpkgs.nixlore.dev>
In-Reply-To: <431307@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#issuecomment-3178559911
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```Nix
qtbase ?
  if (stdenv.hostPlatform.isDarwin && lib.versions.major qtbase.version == "5") then
    lib.warn "Qt5 version of this package will fail to build with sandbox set to true." qtbase
  else
    qtbase,
```
To elaborate on the previous comment, I was considering something like this as a check in the `qhotkey` and `qt-color-widgets` packages, but this seems to be an overkill addition just to handle a niche cache (a Darwin user with `sandbox = true` deciding to make use of Qt5 versions of those two packages over Qt6). If it is still worth doing so, no problem; otherwise, I think the PR can be opened for review proper.
