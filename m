From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.18 -> 1.2.21
Date: Thu, 23 Jul 2026 21:03:53 +0000
Message-ID: <513573.c5063412260@nixpkgs.nixlore.dev>
In-Reply-To: <513573@nixpkgs.nixlore.dev>
References: <513573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513573#issuecomment-5063412260
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test compilation failure is due to https://github.com/strawberrymusicplayer/strawberry/pull/2252

I was able to get a successful build with v1.2.24:

## Updated version, hash and owner (the github repo moved to the `strawberry` org)

```nix
  version = "1.2.24";

  src = fetchFromGitHub {
    owner = "strawberrymusicplayer";
    repo = "strawberry";
    rev = finalAttrs.finalPackage.version;
    hash = "sha256-Ch1S9IakR0f+hxIyTT/VAKoUMMhk4eYEk1IjZi4Mif4=";
  };
```

## Adjusted postPatch (can be dropped once the PR above is merged)

```nix
  postPatch = ''
    substituteInPlace src/context/contextalbum.cpp \
      --replace-fail pictures/strawberry.png pictures/strawberry-grey.png

    # Needed until the following fix is merged:
    # https://github.com/strawberrymusicplayer/strawberry/pull/2252
    substituteInPlace tests/CMakeLists.txt \
      --replace-fail "PkgConfig::GSTREAMER_BASE" "PkgConfig::GSTREAMER_BASE PkgConfig::GSTREAMER_APP"
  '';
```

## Adjusted preCheck (waveform tests need a writable $HOME/.qttest folder)

```nix
  preCheck = ''
    # defaults to "xcb" otherwise, which requires a display
    export QT_QPA_PLATFORM=offscreen

    # The waveformloader test calls QStandardPaths::setTestModeEnabled(true) which
    # expects a writable $HOME
    # https://doc.qt.io/qt-6/qstandardpaths.html#setTestModeEnabled
    # https://github.com/strawberrymusicplayer/strawberry/blob/dc831c03bd5863f133dd9f57eba75dafb27e5cf8/tests/src/waveformloader_test.cpp#L67
    export HOME=$(mktemp -d)
  '';
```
