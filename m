From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.18 -> 1.2.21
Date: Thu, 23 Jul 2026 21:06:26 +0000
Message-ID: <513573.rc3641390890@nixpkgs.nixlore.dev>
In-Reply-To: <513573.patch.4ed9282b387e@nixpkgs.nixlore.dev>
References: <513573@nixpkgs.nixlore.dev> <513573.patch.4ed9282b387e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513573#discussion_r3641390890
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strawberry/package.nix b/pkgs/by-name/st/strawberry/package.nix

```suggestion
    export QT_QPA_PLATFORM=offscreen
    
    # The waveformloader test calls QStandardPaths::setTestModeEnabled(true) which
    # expects a writable $HOME
    # https://doc.qt.io/qt-6/qstandardpaths.html#setTestModeEnabled
    # https://github.com/strawberrymusicplayer/strawberry/blob/dc831c03bd5863f133dd9f57eba75dafb27e5cf8/tests/src/waveformloader_test.cpp#L67
    export HOME=$(mktemp -d)
```
